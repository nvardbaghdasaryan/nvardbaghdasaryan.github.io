# P4-34: PR guard workflow (`checks.yml`)
- Phase/Epic: 4 Build / E5 CI/CD | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: none | Status: TODO

## User story
As Nvard, I want every pull request automatically blocked if it leaks private data or breaks the CSP rules, so that a mistake by any agent cannot reach the public site.

## Acceptance criteria
- AC1 Given `.github/workflows/checks.yml`, When inspected, Then it runs on `pull_request` to `main`, uses only shell (no npm, no third-party scanners), has `permissions: contents: read`, and pins any action (e.g. `actions/checkout`) by full commit SHA with the version in a comment.
- AC2 Given a PR that adds any tracked path under `private/`, When checks run, Then the job fails with a clear message.
- AC3 Given a PR where `site/` contains `tel:` or the country-code pattern from architecture.md §9.1, When checks run, Then the job fails.
- AC4 Given a PR where any `site/**/*.html` contains `style="` or a `<script>` without `src` other than `type="application/ld+json"`, When checks run, Then the job fails.
- AC5 Given a PR where `site/` contains `http://`, When checks run, Then the job fails.
- AC6 Given a PR where `site/` does not exist yet or is clean, When checks run, Then the job passes (no false failure on an empty tree).
- AC7 Given the PR for this task, When reviewed, Then it includes evidence that each check fails on a deliberately bad test branch and passes on a clean one (links or logs), and the test branches are deleted afterward.
- AC8 Given the workflow file, When grepped, Then it does not itself contain the phone number (it searches for a pattern only).

## Content sources
None.

## Out of scope
Branch protection setup (P4-35); HTML validation or Lighthouse in CI (not in the architecture).

## Notes for Coding Agent
- Owner: CI/CD Integration Agent. Create `.github/workflows/checks.yml` only. Refs: architecture.md §9.1; ADR 0003.
- Recommended to merge first, so it guards every later PR.
