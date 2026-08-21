---
description: Validate every E-Hospital role flow end-to-end before release
---

Read `docs/complete-flow-coverage.md` first.

Run a complete flow audit for:
1. Common onboarding/authentication.
2. Patient.
3. Doctor.
4. Delivery Partner.

For each screen:
- verify folder exists
- verify `Screen.dart`, `ScreenCubit.dart`, `ScreenState.dart` exist
- verify Cubit and State are separate
- verify Figma MCP node was inspected
- verify assets/fonts exist locally
- verify navigation entry/exit
- verify interactive actions
- verify loading/error/empty states
- verify form validation
- verify role access guard
- verify API/repository integration or document missing contract

Run:
- dart format
- flutter analyze
- unit tests
- widget tests
- integration tests for critical flows

Do not report the application as complete if any critical flow is broken or unverified.
Create `docs/full-flow-qa-report.md` with pass/fail/blocker status per flow.
