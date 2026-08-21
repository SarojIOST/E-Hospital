---
description: Run a focused E-Hospital Flutter quality audit
---

Run a focused quality pass for the changed feature.

Check:
- separate Cubit/State files
- no business logic in widgets
- no API calls directly from widgets
- correct repository/data separation
- loading/success/error/empty states
- navigation
- responsive/safe-area behavior
- keyboard/form behavior
- accessibility semantics
- no debug logs/secrets/PHI
- `dart format`
- `flutter analyze`
- relevant unit/widget/integration tests
- Figma visual parity for changed screens

Do not make unrelated refactors.
