---
description: Mandatory complete-flow coverage and definition-of-done for E-Hospital
activation: always_on
---

# Complete Flow / Definition of Done

A feature is NOT complete because its screen renders.

A flow is complete only when:
1. Entry route works.
2. UI matches the Figma source node through Figma MCP.
3. Screen folder naming convention is followed.
4. `Screen.dart`, `ScreenCubit.dart`, and `ScreenState.dart` are separate files.
5. User actions work.
6. Navigation works in forward and back directions.
7. Loading/success/empty/error states work where applicable.
8. Validation works.
9. API/repository integration works against the real contract when available.
10. Duplicate submission is prevented.
11. Session/role guards work.
12. Logout/session expiry works.
13. Relevant tests pass.
14. `dart format` passes.
15. `flutter analyze` passes.
16. The complete flow has been manually or integration-tested, not just individual widgets.

## Three-role rule
Shared onboarding/authentication is implemented once:
Splash → Overview/Welcome → Sign In/Join Now → User Selection → common authentication shell.

After role selection/authentication, use isolated role modules:
- Patient
- Doctor
- Delivery Partner

Do not duplicate common onboarding screens for each role unless Figma explicitly proves they are visually/functionally different.

## Flow completeness
Before declaring the app complete, compare implementation against:
`docs/complete-flow-coverage.md`

Every listed screen/action must be marked:
- Implemented
- Tested
- Figma verified
- API verified (or explicitly blocked by missing contract)

Never mark a missing backend contract as implemented by inventing mock API behavior in production code.
