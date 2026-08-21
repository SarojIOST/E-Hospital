---
description: Validate and draft a Conventional Commit for E-Hospital
---

1. Inspect git diff/staged changes.
2. Identify one logical change and its Flutter scope.
3. Run relevant `dart format`, `flutter analyze`, and tests.
4. Check no PHI/secrets/debug logs.
5. Check Cubit and State separation.
6. Draft a Conventional Commit <=72 chars, imperative, no period.
7. Never add AI/Claude attribution.
8. If changes mix unrelated concerns, recommend splitting before commit.
