# Flutter Lint and Static Analysis

## Required commands

dart format --set-exit-if-changed .
flutter analyze
flutter test

## Optional CI checks

dart analyze
flutter pub outdated

## Rules

- no analyzer errors
- no avoidable warnings
- no unused imports
- no dead code
- no deprecated API unless approved
- no debugPrint/print for sensitive production data
- no hardcoded credentials
- const where appropriate
- safe async patterns
- correct null handling

## lint configuration

Keep lint configuration centralized at project root.

Feature agents must not override lint rules locally without approval.

## Suppression

Do not use analyzer ignore comments to hide real problems.

Every suppression must:
- be necessary
- be minimal
- include explanation when non-obvious
