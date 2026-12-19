#!/usr/bin/env bash
# PR guard checks (P4-34, P4-37, ADR 0003, architecture.md §9.1).
# Shell only: bash, git, grep, tr, sed, find. No npm, no third-party scanners.
#
# Usage: pr-checks.sh [repo-root]   (default: current directory)
# Exit 0 = all checks pass, exit 1 = at least one check failed.
#
# This file holds PATTERNS only. It must never contain a real phone number.

set -uo pipefail

ROOT="${1:-.}"
cd "$ROOT" || { echo "::error::Cannot cd to $ROOT"; exit 2; }

SITE="site"
FAILED=0
SEC_FAIL=0

fail() {
  # $1 = check name, $2 = message
  echo "::error title=$1::$2"
  FAILED=1
  SEC_FAIL=1
}

section() {
  SEC_FAIL=0
  echo
  echo "== $1 =="
}

# XML namespace identifiers are names, not fetched resources. They must stay
# http:// by spec (SVG, XLink, sitemap). Only these exact URIs are exempt, and
# only as the whole value of an xmlns / xmlns:<prefix> attribute (P4-37 AC5).
NS_EXEMPT='http://www\.w3\.org/2000/svg|http://www\.w3\.org/1999/xlink|http://www\.w3\.org/1999/xhtml|http://www\.w3\.org/XML/1998/namespace|http://www\.sitemaps\.org/schemas/sitemap/0\.9'
NS_ATTR='(^|[[:space:]])xmlns(:[A-Za-z][A-Za-z0-9._-]*)?[[:space:]]*=[[:space:]]*'
NS_STRIP="s#${NS_ATTR}\"(${NS_EXEMPT})\"#\\1xmlns=\"\"#g; s#${NS_ATTR}'(${NS_EXEMPT})'#\\1xmlns=''#g"

# Phone patterns (generic, no real number anywhere in this file):
# Separators allowed between digit groups: space . / _ ( ) - (P4-38 G1; NBSP
# and its entities are turned into a space by NORMALISE first).
#  PHONE_AM        +374 or 00374 followed by a digit
#  PHONE_AM_BARE   374 with no + or 00, then a 2-3-3 digit subscriber number
#  PHONE_NATIONAL  Armenian national format: 0, area/operator digits, 9 digits in all
#  PHONE_INTL      "+" country code, then at least 7 more digits
#  PHONE_TEL       tel: used as a URL scheme (attribute value, or followed by + / digit / "(")
PHONE_AM='(\+|(^|[^0-9A-Za-z#])00)374[ ./_()-]*[0-9]'
PHONE_AM_BARE='(^|[^0-9.#+])\(?374\)?[ ./_()-]*[0-9]{2}[ ./_()-]*[0-9]{3}[ ./_()-]*[0-9]{3}([^0-9]|$)'
PHONE_NATIONAL='(^|[^0-9.#])0[1-9][0-9]([ ./_()-]*[0-9]){6}([^0-9]|$)'
PHONE_INTL='\+[1-9][0-9]{0,2}[ ./_()-]*[0-9]([ ./_()-]*[0-9]){6,}'
PHONE_TEL='(^|[^A-Za-z0-9])tel:[[:space:]]*[+0-9(]|(href|src)[[:space:]]*=[[:space:]]*["'"'"']?[[:space:]]*tel:'

# Normalisation applied per line (line numbers survive) before the phone checks
# (P4-37 AC3): decode "+" entities and fullwidth plus, delete zero-width
# characters (U+200B, U+200C, U+200D, U+2060, U+FEFF) and their entities, and
# turn the non-breaking space (U+00A0, &nbsp;, &NonBreakingSpace;, &#160;,
# &#xa0;) into a plain space (P4-38 G1).
# Raw bytes are built with $'..' so the script runs the same on GNU and BSD sed.
FW_PLUS=$'\xef\xbc\x8b'
ZW_CHARS=$'\xe2\x80\x8b|\xe2\x80\x8c|\xe2\x80\x8d|\xe2\x81\xa0|\xef\xbb\xbf'
NBSP=$'\xc2\xa0'
NORMALISE="s/&#0*43;/+/g; s/&#[xX]0*2[bB];/+/g; s/&plus;/+/g; s/${FW_PLUS}/+/g; s/${ZW_CHARS}//g; s/&#(8203|8204|8205|8288|65279|[xX]200[bBcCdD]|[xX]2060|[xX][fF][eE][fF][fF]);//g; s/${NBSP}/ /g; s/&(nbsp|NonBreakingSpace);/ /g; s/&#0*160;/ /g; s/&#[xX]0*[aA]0;/ /g"

# SVG geometry values look like digit runs. Blank them before the plus-less
# patterns only (P4-37 AC11).
SVG_BLANK="s/(^|[[:space:]])(d|points|viewBox|transform)([[:space:]]*=[[:space:]]*)(\"[^\"]*\"|'[^']*')/\\1\\2\\3\"\"/g"

# Opening tags, aware of quoted attribute values (a ">" inside quotes does not end the tag).
TAG_RE='<[A-Za-z]([^>"'"'"']|"[^"]*"|'"'"'[^'"'"']*'"'"')*>'

# Binary assets are excluded by file extension only (P4-38 G2). Every other
# file is text and is scanned, whatever its extension (or none), even if it
# contains NUL bytes: content is read through read_text, which deletes NULs,
# and grep runs with -a, so a NUL can never make a file look binary.
BINARY_EXT='\.(woff2|woff|png|jpg|jpeg|gif|webp|avif|ico)$'

# The one file exempt from the insecure-http check (verbatim SIL OFL licence,
# which must keep its http:// URL). Compared as the full relative path. It is
# still scanned by every other check (P4-38 L1).
HTTP_EXEMPT_PATH="$SITE/assets/fonts/OFL.txt"

# Print a file's content with NUL bytes removed.
read_text() {
  LC_ALL=C tr -d '\000' < "$1"
}

# List text files under a directory (NUL-separated). Paths are matched in bash
# as whole strings ([[ =~ ]]), never line by line, so a newline in a file name
# cannot fake an extension (P4-38 M-38.1). The body runs in a subshell so the
# case-insensitive matching does not leak into the rest of the script.
text_files() (
  # $1 = directory, $2 = optional ERE the file path must match (default: all files)
  shopt -s nocasematch
  local f
  while IFS= read -r -d '' f; do
    [[ $f =~ $BINARY_EXT ]] && continue
    if [ -n "${2:-}" ]; then
      [[ $f =~ $2 ]] || continue
    fi
    printf '%s\0' "$f"
  done < <(find "$1" -type f -not -path '*/.git/*' -print0)
)

# Run sed expression(s) over each text file, then grep the result with
# file:line prefixes. $1 = sed script, $2 = grep flags, $3 = pattern,
# $4 = optional path ERE, $5 = optional exact path to skip
scan() {
  local f
  while IFS= read -r -d '' f; do
    [ -n "${5:-}" ] && [ "$f" = "$5" ] && continue
    read_text "$f" | LC_ALL=C sed -E "$1" | LC_ALL=C grep -aHn "$2" --label="$f" -e "$3" || true
  done < <(text_files "$SITE" "${4:-}")
}

# Flatten a file (newlines to spaces) and print its opening tags, one per line.
tags_of() {
  read_text "$1" | tr '\n\r' '  ' | LC_ALL=C grep -aoE "$TAG_RE" || true
}

# ---------------------------------------------------------------------------
section "1. No tracked files under private/"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  PRIVATE_FILES="$(git ls-files -- 'private/' ':(glob)**/private/**')"
  if [ -n "$PRIVATE_FILES" ]; then
    echo "$PRIVATE_FILES"
    fail "private-files" "Tracked files found under private/. This folder holds source evidence and must never be committed. Remove them with 'git rm --cached' and keep private/ in .gitignore."
  else
    echo "OK: no tracked paths under private/"
  fi
else
  fail "private-files" "Not a git work tree; cannot list tracked files."
fi

# ---------------------------------------------------------------------------
if [ ! -d "$SITE" ]; then
  echo
  echo "site/ does not exist yet: checks 2-6 skipped (nothing to scan)."
else
  # -------------------------------------------------------------------------
  section "2. No phone numbers or tel: links in site/"
  HITS="$(scan "$NORMALISE" -iE "$PHONE_TEL")"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "phone-tel" "site/ contains a 'tel:' link or tel: number. The phone number is not approved for the public site (brief D1)."
  fi
  HITS="$(scan "$NORMALISE" -E "$PHONE_AM")"
  HITS2="$(scan "$NORMALISE; $SVG_BLANK" -E "$PHONE_AM_BARE")"
  if [ -n "$HITS$HITS2" ]; then
    [ -n "$HITS" ] && echo "$HITS"
    [ -n "$HITS2" ] && echo "$HITS2"
    fail "phone-am" "site/ contains an Armenian country-code (374) phone pattern. Phone numbers must not be published (brief D1)."
  fi
  HITS="$(scan "$NORMALISE; $SVG_BLANK" -E "$PHONE_NATIONAL")"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "phone-am-national" "site/ contains an Armenian national-format (0XX XXXXXX) phone pattern. Phone numbers must not be published (brief D1)."
  fi
  HITS="$(scan "$NORMALISE" -E "$PHONE_INTL")"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "phone-intl" "site/ contains an international phone-number pattern. Phone numbers must not be published (brief D1)."
  fi
  [ "$SEC_FAIL" -eq 0 ] && echo "OK: no tel: links or phone patterns"

  # -------------------------------------------------------------------------
  section "3. No inline styles in site/**/*.html"
  HITS="$(scan 's/^//' -iE '(^|[[:space:]"'"'"'])style[[:space:]]*=' '\.html$')"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "inline-style" "Inline style attributes found in HTML. Use classes and design tokens in CSS instead (CSP: style-src 'self')."
  fi
  STYLE_FAIL=0
  while IFS= read -r -d '' f; do
    if read_text "$f" | tr '\n\r' '  ' | LC_ALL=C grep -aqiE '<style([[:space:]/>]|$)'; then
      echo "$f: <style> element"
      STYLE_FAIL=1
    fi
  done < <(find "$SITE" -type f -name '*.html' -print0)
  if [ "$STYLE_FAIL" -ne 0 ]; then
    fail "inline-style-block" "<style> element found in HTML. Put styles in a CSS file under site/assets/css/ (CSP: style-src 'self')."
  fi
  [ "$SEC_FAIL" -eq 0 ] && echo "OK: no inline style attributes or <style> elements"

  # -------------------------------------------------------------------------
  section "4. No inline executable <script> in site/**/*.html"
  SCRIPT_FAIL=0
  while IFS= read -r -d '' f; do
    # Flatten newlines so multi-line opening tags are seen whole.
    TAGS="$(read_text "$f" | tr '\n\r' '  ' | LC_ALL=C grep -aoiE '<script([[:space:]][^>]*)?>' || true)"
    [ -z "$TAGS" ] && continue
    while IFS= read -r tag; do
      if printf '%s' "$tag" | grep -qiE '[[:space:]]src[[:space:]]*='; then
        continue
      fi
      # Exact type only: "application/ld+jsonp" or "...ld+json-x" are not exempt.
      if printf '%s' "$tag" | grep -qiE 'type[[:space:]]*=[[:space:]]*["'"'"']?application/ld\+json(["'"'"'[:space:]>]|$)'; then
        continue
      fi
      echo "$f: $tag"
      SCRIPT_FAIL=1
    done <<< "$TAGS"
  done < <(find "$SITE" -type f -name '*.html' -print0)
  if [ "$SCRIPT_FAIL" -ne 0 ]; then
    fail "inline-script" "Inline <script> without src found. Move code to an external file under site/assets/js/ (only type=\"application/ld+json\" may be inline)."
  else
    echo "OK: no inline executable scripts"
  fi

  # -------------------------------------------------------------------------
  section "5. No http:// references in site/ (all text files)"
  HITS="$(scan "$NS_STRIP" -iE 'http://' '' "$HTTP_EXEMPT_PATH")"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "insecure-http" "site/ references http://. Use https:// (or a relative path). Exempt: exact XML namespace URIs in xmlns attributes (SVG, sitemap) and the file $HTTP_EXEMPT_PATH (verbatim font licence)."
  else
    echo "OK: no http:// references (xmlns namespace URIs and $HTTP_EXEMPT_PATH exempt)"
  fi

  # -------------------------------------------------------------------------
  section "6. No inline event handlers or javascript: URLs in site/**/*.html"
  HANDLER_FAIL=0
  JSURL_FAIL=0
  while IFS= read -r -d '' f; do
    TAGS="$(tags_of "$f")"
    [ -z "$TAGS" ] && continue
    while IFS= read -r tag; do
      # Remove quoted values first, so text inside attribute values is not read as an attribute.
      BARE="$(printf '%s' "$tag" | LC_ALL=C sed -E "s/\"[^\"]*\"|'[^']*'//g")"
      if printf '%s' "$BARE" | LC_ALL=C grep -qiE '[[:space:]/]on[a-z]+[[:space:]]*='; then
        echo "$f: $tag"
        HANDLER_FAIL=1
      fi
      if printf '%s' "$tag" | LC_ALL=C grep -qiE '[[:space:]/](href|src|action|formaction|xlink:href)[[:space:]]*=[[:space:]]*["'"'"']?[[:space:]]*javascript:'; then
        echo "$f: $tag"
        JSURL_FAIL=1
      fi
    done <<< "$TAGS"
  done < <(find "$SITE" -type f -name '*.html' -print0)
  if [ "$HANDLER_FAIL" -ne 0 ]; then
    fail "inline-handler" "Inline event-handler attribute (on...=) found in HTML. Attach listeners in site/assets/js/ (CSP: script-src 'self')."
  fi
  if [ "$JSURL_FAIL" -ne 0 ]; then
    fail "javascript-url" "javascript: URL found in an href/src/action/formaction attribute. Use a real link or a button with an external listener."
  fi
  [ "$SEC_FAIL" -eq 0 ] && echo "OK: no inline handlers or javascript: URLs"
fi

echo
if [ "$FAILED" -ne 0 ]; then
  echo "RESULT: FAIL. Fix the errors above before this PR can merge."
  exit 1
fi
echo "RESULT: PASS. All PR guard checks passed."
exit 0
