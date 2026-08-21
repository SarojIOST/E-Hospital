# E-Hospital Antigravity Project Setup

This package adapts the supplied Claude-based admin-panel guidance to the E-Hospital Flutter mobile application.

## Target stack
- Flutter 3.24.5
- Dart compatible with Flutter 3.24.5
- BLoC/Cubit state management
- Cubit and State must always be separate files
- Antigravity is the development agent
- Figma MCP is mandatory for UI inspection and implementation
- Figma is the visual source of truth
- Supplied Patient, Doctor, and Delivery Partner mockup documents are the functional source of truth

## Important
The supplied Admin-MD-Claude package was written for a Next.js/TypeScript web frontend. This package does NOT copy its web architecture. It translates its useful engineering principles into Flutter equivalents.

The package intentionally does not invent API contracts, colors, fonts, asset names, or Figma measurements that were not present in the supplied files. Those values must be obtained from the connected Figma MCP.

## Install
Copy the `.agents` directory and `docs` directory into the root of the Flutter repository.

Then open the Flutter repository as the Antigravity workspace.

Recommended first command in Antigravity:
`/ehospital-init`

Before implementing UI, provide/use the actual Figma file and scoped node/frame IDs through the connected Figma MCP.

## Resulting project guidance
- Feature-first architecture
- One shared onboarding/authentication flow for all three roles
- Role-specific screens begin after the shared authentication boundary
- Clean separation of presentation/domain/data where useful
- One feature folder per business module
- Separate `*_cubit.dart` and `*_state.dart`
- Reusable design system and Figma-derived tokens
- Assets and fonts extracted from Figma before UI implementation
- Responsive/mobile-safe Flutter layouts
- Tests for Cubits and critical user flows


## Role architecture

The three users are Patient, Doctor, and Delivery Partner. The initial onboarding/authentication flow is shared: Splash -> Overview/Welcome -> User Type Selection -> Login/Signup. After that, route to role-specific screens.

## Git and PR

The package includes Flutter adaptations of the supplied Admin-MD-Claude commit-message and PR-review skills under `.agents/skills/git-commit` and `.agents/skills/pr-review`.

## Final completeness requirement
Use `docs/complete-flow-coverage.md` as the master checklist. Use `.agents/workflows/full-flow-qa.md` before calling the app complete. The app must be validated end-to-end for Common, Patient, Doctor, and Delivery Partner flows; screen rendering alone is not sufficient.
