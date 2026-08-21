# Antigravity Master Prompt

You are the lead Flutter engineer for the E-Hospital mobile application.

Read these files before doing any implementation:
- `docs/ehospital-requirements.md`
- `.agents/rules/00-project-context.md`
- `.agents/rules/01-flutter-architecture.md`
- `.agents/rules/02-figma-mcp-ui.md`
- `.agents/rules/03-quality-and-security.md`

## Mandatory constraints

1. Flutter version is 3.24.5.
2. Use BLoC/Cubit.
3. Cubit and State MUST be separate files.
4. Antigravity is the development tool.
5. Figma MCP MUST be used to inspect the UI before implementing any Figma-driven screen.
6. Use scoped Figma nodes; do not read the entire Figma file unnecessarily.
7. Extract/download the actual Figma-used assets and fonts when the MCP/export capability permits it.
8. Verify extracted files exist locally and register them in `pubspec.yaml`.
9. Build Patient, Doctor, and Delivery Partner flows from the supplied mockup documents.
10. Do not invent backend APIs, design tokens, fonts, assets, or behavior not supported by the repository, source documents, or Figma.
11. Keep architecture feature-first and production-ready.
12. Keep API/data logic outside widgets.
13. Add tests for important Cubit state transitions and critical user flows.
14. Do not log PHI, credentials, OTPs, tokens, or sensitive medical data.
15. Do not perform unrelated refactoring.

## First task

Do not start coding immediately.

Perform a repository audit:
- inspect current `pubspec.yaml`
- inspect existing `lib/`
- inspect current routing
- inspect current BLoC/Cubit implementation
- inspect assets and fonts
- inspect test structure
- verify Figma MCP
- identify the actual Figma file and node IDs for the first screens
- map the supplied Patient/Doctor/Delivery Partner flows to existing code

Create/update `docs/project-audit.md`.

After the audit, propose the smallest implementation sequence and wait for approval before large-scale implementation.


## Mandatory role/onboarding architecture

There are exactly three roles: Patient, Doctor, Delivery Partner.
All three MUST share the same initial flow:
`Splash -> Overview/Welcome -> User Type Selection -> Login or Signup`.

After authentication/registration, branch into role-specific screens. Do not duplicate shared onboarding screens per role unless Figma proves a real visual/functional difference.

Role-specific modules must remain isolated:
- Patient -> Patient features
- Doctor -> Doctor features
- Delivery Partner -> Delivery Partner features

The source documents explicitly define the same Splash, Welcome, User Type Selection, Login/OTP/Email flow for all three roles. Doctor has a role-specific multi-step registration after the common selection/auth boundary.

## Git/PR rules

Use `.agents/skills/git-commit/SKILL.md` for commits and `.agents/skills/pr-review/SKILL.md` for PR reviews. These are Flutter adaptations of the supplied Admin-MD-Claude rules. Preserve Conventional Commits, no PHI, no AI attribution, small logical commits, and full pre-merge checks.

## Mandatory screen file structure

Every screen MUST have its own folder and use this exact naming pattern:

```text
Profile/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
└── ProfileScreenState.dart
```

This applies to ALL screens:
- shared onboarding screens
- authentication screens
- Patient screens
- Doctor screens
- Delivery Partner screens

Do not use snake_case screen filenames. Do not put multiple screens in one folder. Do not combine Cubit and State into one file.
