#!/usr/bin/env bash
# PR guard checks (P4-34, ADR 0003, architecture.md §9.1).
# Shell only: bash, git, grep, tr, sed. No npm, no third-party scanners.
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
# http:// by spec (SVG, XLink, sitemap). Only these exact URIs are exempt.
NS_EXEMPT='http://www\.w3\.org/2000/svg|http://www\.w3\.org/1999/xlink|http://www\.w3\.org/1999/xhtml|http://www\.w3\.org/XML/1998/namespace|http://www\.sitemaps\.org/schemas/sitemap/0\.9'

# Phone patterns (generic):
#  - Armenian country code: +374 or 00374 followed by a digit (spaces/dots/dashes allowed)
#  - Any international number: "+" country code, then at least 7 more digits,
#    optionally separated by spaces, dots, dashes or parentheses.
PHONE_AM='(\+|(^|[^0-9A-Za-z#])00)374[ .()-]*[0-9]'
PHONE_INTL='\+[1-9][0-9]{0,2}[ .()-]*[0-9]([ .()-]*[0-9]){6,}'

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
  echo "site/ does not exist yet: checks 2-5 skipped (nothing to scan)."
else
  # -r recursive, -I skip binary files (fonts, images), -n line numbers
  GREP_SITE=(grep -rIn --exclude-dir=.git)

  # -------------------------------------------------------------------------
  section "2. No phone numbers or tel: links in site/"
  HITS="$("${GREP_SITE[@]}" -i 'tel:' "$SITE" || true)"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "phone-tel" "site/ contains a 'tel:' link. The phone number is not approved for the public site (brief D1)."
  fi
  HITS="$("${GREP_SITE[@]}" -E "$PHONE_AM" "$SITE" || true)"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "phone-am" "site/ contains an Armenian country-code (+374) phone pattern. Phone numbers must not be published (brief D1)."
  fi
  HITS="$("${GREP_SITE[@]}" -E "$PHONE_INTL" "$SITE" || true)"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "phone-intl" "site/ contains an international phone-number pattern. Phone numbers must not be published (brief D1)."
  fi
  [ "$SEC_FAIL" -eq 0 ] && echo "OK: no tel: links or phone patterns"

  # -------------------------------------------------------------------------
  section "3. No inline style attributes in site/**/*.html"
  HITS="$("${GREP_SITE[@]}" -iE --include='*.html' '(^|[[:space:]"'"'"'])style[[:space:]]*=' "$SITE" || true)"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "inline-style" "Inline style attributes found in HTML. Use classes and design tokens in CSS instead (CSP: style-src 'self')."
  else
    echo "OK: no inline style attributes"
  fi

  # -------------------------------------------------------------------------
  section "4. No inline executable <script> in site/**/*.html"
  SCRIPT_FAIL=0
  while IFS= read -r -d '' f; do
    # Flatten newlines so multi-line opening tags are seen whole.
    TAGS="$(tr '\n\r' '  ' < "$f" | grep -oiE '<script([[:space:]][^>]*)?>' || true)"
    [ -z "$TAGS" ] && continue
    while IFS= read -r tag; do
      if printf '%s' "$tag" | grep -qiE '[[:space:]]src[[:space:]]*='; then
        continue
      fi
      if printf '%s' "$tag" | grep -qiE 'type[[:space:]]*=[[:space:]]*["'"'"']?application/ld\+json'; then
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
  section "5. No http:// references in site/"
  HITS="$("${GREP_SITE[@]}" -i 'http://' "$SITE" \
    | sed -E "s#${NS_EXEMPT}##g" \
    | grep -i 'http://' || true)"
  if [ -n "$HITS" ]; then
    echo "$HITS"
    fail "insecure-http" "site/ references http://. Use https:// (or a relative path). Only XML namespace URIs (SVG, sitemap) are exempt."
  else
    echo "OK: no http:// references (XML namespace URIs exempt)"
  fi
fi

echo
if [ "$FAILED" -ne 0 ]; then
  echo "RESULT: FAIL. Fix the errors above before this PR can merge."
  exit 1
fi
echo "RESULT: PASS. All PR guard checks passed."
exit 0
