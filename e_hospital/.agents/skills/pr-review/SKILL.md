---
name: pr-review
description: Use for E-Hospital Flutter PR/diff reviews and pre-merge checks.
---

# E-Hospital Pull Request Review Standard

This is the Flutter adaptation of the supplied Admin-MD-Claude PR review standard. Keep its intent; replace web-specific checks with Flutter equivalents.

## 1. Pre-flight
- [ ] `dart format` passes for changed Dart files.
- [ ] `flutter analyze` passes.
- [ ] Relevant unit/widget/integration tests pass.
- [ ] Commit messages follow Conventional Commits.
- [ ] No Claude/AI attribution appears in commits or PR text. This is a blocking issue.
- [ ] No PHI, secrets, tokens, OTPs, or patient-identifiable data.

## 2. Architecture
- [ ] Feature is in the correct feature folder.
- [ ] Widgets do not contain API/business logic.
- [ ] Repository/data access is separated appropriately.
- [ ] Cubit and State are separate files.
- [ ] No state class is declared inside a Cubit file.
- [ ] Shared auth/onboarding screens are not duplicated for the three roles.
- [ ] Patient/Doctor/Delivery Partner screens remain role-isolated after authentication.

## 3. Figma/design review
- [ ] Exact Figma frame/node was inspected through Figma MCP.
- [ ] Design tokens are used instead of unexplained hardcoded values.
- [ ] Typography/font family and weights match Figma.
- [ ] Required assets were extracted/exported and local files verified.
- [ ] Responsive/safe-area/keyboard behavior checked.
- [ ] Changed UI has before/after evidence or a Figma comparison when practical.

## 4. Accessibility
- [ ] Semantics for meaningful controls/images.
- [ ] Touch targets are usable.
- [ ] Text scaling does not break layouts.
- [ ] Keyboard and focus behavior checked on forms.
- [ ] Contrast follows the Figma/design system.

## 5. Functional review
- [ ] Common flow remains Splash -> Overview/Welcome -> User Type -> Login/Signup.
- [ ] Patient role routes only to Patient modules.
- [ ] Doctor role routes only to Doctor modules.
- [ ] Delivery Partner role routes only to Delivery Partner modules.
- [ ] Back navigation and logout return to the shared authentication boundary correctly.

## 6. Testing
- [ ] Cubit state transitions covered.
- [ ] Critical widgets covered.
- [ ] Critical end-to-end flows covered.
- [ ] Role routing tested for all three roles.

## Verdict
End with exactly one: **Approve**, **Request changes**, or **Needs info**.
