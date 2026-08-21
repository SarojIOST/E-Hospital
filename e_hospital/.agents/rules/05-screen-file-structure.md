---
description: Mandatory one-folder-per-screen Flutter file structure for E-Hospital
activation: always_on
---

# Screen Folder and File Naming Convention

Every E-Hospital screen MUST have its own folder.

The folder name and the three primary Dart files must follow the screen name exactly in PascalCase.

Example:

lib/features/patient/presentation/screens/profile/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
└── ProfileScreenState.dart

Do NOT use:
- profile_screen.dart
- profile_cubit.dart
- profile_state.dart
- a shared folder containing unrelated screens
- a Cubit and State class inside the Screen file

## Required pattern

<Feature>/<presentation>/screens/<ScreenName>/
├── <ScreenName>Screen.dart
├── <ScreenName>ScreenCubit.dart
└── <ScreenName>ScreenState.dart

For a Profile screen:

Profile/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
└── ProfileScreenState.dart

For Login:

Login/
├── LoginScreen.dart
├── LoginScreenCubit.dart
└── LoginScreenState.dart

For Doctor Details:

DoctorDetails/
├── DoctorDetailsScreen.dart
├── DoctorDetailsScreenCubit.dart
└── DoctorDetailsScreenState.dart

## All screens

Every screen gets this structure, even if the screen currently has very little state.

If a screen genuinely needs no state-management logic, still create the State/Cubit files only when required by the implementation; however, for this E-Hospital project the default and preferred pattern is all three files per screen.

## Screen-specific widgets

If a screen requires private/reusable widgets, keep them inside the same screen folder:

Profile/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
├── ProfileScreenState.dart
├── widgets/
│   ├── ProfileHeader.dart
│   └── ProfileInfoCard.dart

Do not create a global widget merely because it is used by one screen.

## Shared widgets

Only genuinely cross-feature/cross-screen components belong in:

lib/core/design_system/widgets/

or

lib/shared/widgets/

## Naming

Use PascalCase for:
- folders representing screens
- screen Dart files
- Cubit Dart files
- State Dart files
- screen classes
- Cubit classes
- State classes

Examples:
- ProfileScreen
- ProfileScreenCubit
- ProfileScreenState

## Cubit/state separation

`ProfileScreen.dart` MUST contain only screen UI/composition and screen interaction wiring.

`ProfileScreenCubit.dart` MUST contain Cubit logic.

`ProfileScreenState.dart` MUST contain state classes/state data.

Never define `ProfileScreenState` inside `ProfileScreenCubit.dart`.
Never define Cubit business logic inside the screen widget.
