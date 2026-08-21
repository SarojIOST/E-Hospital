# Antigravity Full Application Build Prompt

Build the E-Hospital Flutter mobile app from the supplied flow documents and the connected Figma MCP.

## Non-negotiable stack
- Flutter 3.24.5
- BLoC/Cubit
- Antigravity as development agent
- Figma MCP for every Figma-driven UI implementation
- Cubit and State are ALWAYS separate files

## Non-negotiable screen structure
Every app screen must have its own folder:

`Profile/`
- `ProfileScreen.dart`
- `ProfileScreenCubit.dart`
- `ProfileScreenState.dart`

Use PascalCase exactly as shown. Apply this to every screen in Common, Patient, Doctor and Delivery Partner modules.

## Product flow
All three roles share:
Splash → Overview/Welcome → Sign In or Join Now → User Type Selection → authentication/signup.

After that, screens are role-specific.

Do not duplicate common onboarding screens for each role.

## Source requirements
Read:
- `docs/ehospital-requirements.md`
- `docs/complete-flow-coverage.md`
- `.agents/rules/00-project-context.md`
- `.agents/rules/01-flutter-architecture.md`
- `.agents/rules/02-figma-mcp-ui.md`
- `.agents/rules/04-shared-onboarding-role-routing.md`
- `.agents/rules/05-screen-file-structure.md`
- `.agents/rules/06-complete-flow-and-done-definition.md`

## Implementation order
1. Audit existing repository.
2. Verify Figma MCP and exact file/node IDs.
3. Extract design tokens.
4. Extract/download Figma assets and fonts where available; verify local files.
5. Build common onboarding/authentication.
6. Build Patient flow end-to-end.
7. Build Doctor flow end-to-end.
8. Build Delivery Partner flow end-to-end.
9. Add role/session guards.
10. Run full-flow QA.
11. Fix all blockers.

## No fake completion
Do not say "implemented" when only UI is present. A screen is implemented only when its interactions, navigation, state handling, validation, API/repository boundary, and tests are complete to the extent supported by the available backend contract.

If API contracts or Figma assets are missing, clearly report them as blockers instead of inventing them.
