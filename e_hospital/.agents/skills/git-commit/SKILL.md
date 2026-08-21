---
name: git-commit
description: Use when drafting or creating a Git commit for E-Hospital.
---

# E-Hospital Commit Standard

Adapt the supplied Admin-MD-Claude Conventional Commits rules to Flutter.

Format:
`<type>(<scope>): <short summary>`

Types:
- feat
- fix
- refactor
- style
- test
- docs
- chore
- perf
- ci
- build
- revert

Rules inherited from Admin-MD-Claude:
1. Subject <= 72 characters.
2. Imperative mood.
3. No trailing period.
4. One logical change per commit.
5. Body explains why, not a restatement of the diff.
6. Add `Refs: TICKET-123` when a ticket exists.
7. Add `BREAKING CHANGE:` when a shared public API/route/state contract is breaking.
8. Never include PHI or patient-identifiable information.
9. Never add Claude/AI attribution, `Co-Authored-By: Claude`, or generated-by-AI footers.

Flutter scopes should prefer:
`auth`, `patient`, `doctor`, `delivery-partner`, `appointments`, `consultation`, `chat`, `pharmacy`, `laboratory`, `prescription`, `medication-delivery`, `notifications`, `ambulance`, `design-system`, `navigation`, `a11y`, `deps`.

Before finalizing:
- inspect changed files
- confirm unrelated changes are not bundled
- run relevant format/analyze/tests
- confirm no secrets/PHI/debug logs
- confirm Cubit and State remain separate files

Example:
`feat(auth): add shared role selection flow`
