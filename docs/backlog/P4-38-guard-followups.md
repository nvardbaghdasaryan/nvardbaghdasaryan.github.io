# P4-38: PR guard follow-ups (NBSP and slash separators, NUL bytes, http deny-list)
- Phase/Epic: 4 Build / E5 CI/CD | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-37 | Status: TODO
- Sprint: Sprint 1, wave 1c
- Origin: `docs/security-reviews/wave-1b.md` G1, G2, L1 (and L2); `docs/reviews/wave-1b.md` F-37.1 (file-type allow-list fails open), F-37.2 (stale comment at `pr-checks.sh:115`)

## User story
As Nvard, I want the PR guard to catch phone numbers written with non-breaking spaces, slashes or underscores, to scan every text file under `site/` even if it contains a NUL byte, and to check every text file for `http://` except the verbatim font licence, so that the guard fails closed before my contact details land in `site/` in Sprint 2.

## Acceptance criteria
All test cases below are **fake fixtures**. They are made only of the digits 0 and 9 and are created in throwaway git repos in the scratchpad, never in this repo. "Blocked" means `pr-checks.sh` exits 1 and names the check. "Allowed" means exit 0, unless another check fails.

**G1: more separators**
- AC1 Given `site/index.html` contains a national-format number whose groups are separated by `&nbsp;`, `&#160;`, `&#xa0;`/`&#xA0;` or a raw NBSP (U+00A0), When checks run, Then the job fails with `phone-am-national`. Blocked: `099&nbsp;000&nbsp;000`, `099&#160;000&#160;000`, `099&#xA0;000&#xa0;000`, `099` + U+00A0 + `000` + U+00A0 + `000`. Allowed: `Nvard&nbsp;Baghdasaryan`, `8+&nbsp;years`, `2016&nbsp;–&nbsp;2024`, `&#160;` on its own.
- AC2 Given a number whose groups are separated by `/` or `_`, When checks run, Then the job fails with a phone check (`phone-am-national` for national form, `phone-am` for `374` forms). Blocked: `099/000/000`, `099_000_000`, `374/99/000/000`, `+374_99_000_000`. Allowed: the real asset paths and names in `site/` (e.g. `assets/fonts/inter-latin-wght-normal.woff2`, `assets/img/…`), `2016/2024`, `font-size: 0.9rem / 1.5`, `id="section_09"`.
- AC3 Given the same NBSP, `/` and `_` separators in a `+374` (`phone-am`) or other `+`-prefixed international form, When checks run, Then the job fails. Blocked: `+374&nbsp;99&nbsp;000&nbsp;000`, `+374` + U+00A0 + `99` + U+00A0 + `000000`, `+99/000/000/000` (`phone-intl`). Allowed: `calc(100% + 2rem)`, `nth-child(2n+1)`.

**G2: NUL bytes do not hide text files**
- AC4 Given a text file under `site/` (any file that is not a binary asset excluded by extension: `.woff2`, `.woff`, `.png`, `.jpg`, `.jpeg`, `.gif`, `.webp`, `.avif`, `.ico`) that contains one or more NUL bytes, When checks run, Then it is still scanned by every content check, or the job fails with a named check (e.g. `nul-byte`) that reports the file. Blocked: `index.html` = `<p>099 000 000</p>` followed by one NUL byte; `assets/css/x.css` = one NUL byte then `a{background:url(http://x.test/a.png)}`; `notes.txt` with a NUL and `+374 99 000 000`. Allowed: the real `site/assets/fonts/*.woff2` and `site/assets/img/*.png` / `*.ico` (still excluded, not scanned, no failure).
- AC5 Given the binary-asset exclusion, When a file with a binary extension is added, Then it is excluded by extension only, not by `grep -I`. A text file with an unknown or missing extension (e.g. `site/a.xhtml`, `site/CNAME`, `site/a.jsonld`) is scanned. Blocked: `site/a.jsonld` with `+374 99 000 000`; `site/CNAME` with `099 000 000`. Allowed: `site/CNAME` containing only `example.test`.

**L1 / F-37.1: `http://` check is a deny-list**
- AC6 Given `http://` in any text file under `site/`, When checks run, Then the job fails with `insecure-http`, whatever the file extension, except for exactly one exempt path, `site/assets/fonts/OFL.txt`. Blocked: `site/robots.txt` with `Sitemap: http://x.test/sitemap.xml`; `site/a.xhtml`, `site/a.jsonld`, `site/notes.txt`, `site/assets/fonts/README.txt` and `site/other/OFL.txt` each containing `http://x.test`. Allowed: the real `site/assets/fonts/OFL.txt` (contains `http://scripts.sil.org/OFL`), and the anchored `xmlns` exemption from P4-37 AC5 (`<svg xmlns="http://www.w3.org/2000/svg">`).
- AC7 Given `site/assets/fonts/OFL.txt`, When the phone checks run, Then it is still scanned for phone patterns (the exemption applies to `insecure-http` only). Blocked: `+374 99 000 000` appended to a fixture copy of `site/assets/fonts/OFL.txt`.

**F-37.2: comment**
- AC8 Given `pr-checks.sh`, When read, Then the "site/ does not exist yet" message names the real check range (currently "checks 2-6"), matching the section numbers in the script after this change.

**No regressions**
- AC9 Given every P4-34 fixture (QA wave 1a N1–N10, P1–P4) and every P4-37 fixture (AC1–AC12, plus the wave 1b Security Reviewer re-run table), When checks run, Then each gives the same exit code and check name as before.
- AC10 Given the real `site/` tree on the branch, When `bash .github/scripts/pr-checks.sh .` runs, Then it prints `RESULT: PASS` and exits 0.
- AC11 Given `pr-checks.sh`, When grepped, Then it contains no run of 7 or more consecutive digits and no real phone number in any form. The PR description lists every fixture above with its exit code and check name.
- AC12 Given the workflow, When inspected, Then it still uses only bash, git, grep, sed, tr and find (no npm, no new actions), and `.github/workflows/checks.yml` is unchanged.

## Content sources
None. Never write, copy or derive the real phone number, in code, fixtures, comments or the PR. Use only the 0/9 fake numbers above.

## Out of scope
- **G3** multi-line phone numbers (a number split across a newline). Accepted in RAID R21.
- **G4** entity and handler evasions (`&#43` without `;`, numbers right after `.` or `#`, quote-joining handler tricks, `java<TAB>script:`, `&#106;avascript:`, `&#116;el:`, SVG-geometry blanking on non-SVG elements). Accepted in RAID R21: the CSP (`script-src 'self'`, no `unsafe-inline`) covers handlers, and the primary control is never putting the phone number in content.
- Separators other than those listed (e.g. `0 99 000 000`, `(0)99 000 000` from G1 are not required; the Coding Agent may catch them only if no AC10 false positive results).
- Scanning `docs/` or text inside binary files.
- Logging full font SHA-256 hashes and the I1 environment rule (PM / DevOps follow-ups).

## Notes for Coding Agent
- Owner: CI/CD Integration Agent. Modify `.github/scripts/pr-checks.sh` **only**. Refs: architecture.md §9.1, §10.3 (CSP); ADR 0003; P4-37 notes.
- Branch: `fix/P4-38-guard-followups`. Any diff under `.github/` is security-relevant: the Security Reviewer must re-run the G1, G2 and L1 fixtures plus the P4-37 table.
- G1: in `NORMALISE` (`pr-checks.sh:57`), turn `&nbsp;`, `&#0*160;`, `&#[xX]0*[aA]0;` and the raw UTF-8 bytes `\xc2\xa0` (match with `LC_ALL=C` sed, as for the zero-width chars) into a plain space. Add `/` and `_` to the separator class `[ .()-]` in `PHONE_AM`, `PHONE_AM_BARE`, `PHONE_NATIONAL` and `PHONE_INTL` (`:45-48`), e.g. `[ ./_()-]` (keep `-` last). Check AC2's allowed cases (asset paths, `0.9rem / 1.5`) against AC10.
- G2: `text_files()` (`:67-74`) uses `grep -I`, which skips NUL-containing files. Select files by extension instead: exclude a fixed binary list (`woff2|woff|png|jpg|jpeg|gif|webp|avif|ico`) and treat everything else as text. Then either scan with `grep -a` (and strip NULs with `tr -d '\000'` before the sed/grep pipeline), or fail with one named check (`nul-byte`) for any non-binary file that contains a NUL. Either option meets AC4; pick one and state it in the PR.
- L1 / F-37.1: remove the `WEB_FILES` allow-list (`:79-81`) from the `http://` check (`:192`). Scan all text files and skip exactly the path `site/assets/fonts/OFL.txt` (compare the full relative path, not a basename or `*.txt` glob). Update the comment at `:79-80` to say so.
- F-37.2: fix the message at `:115` so the check range matches the script's section numbers.
- Keep one `fail` name per check so reviewers can map fixtures to ACs.
