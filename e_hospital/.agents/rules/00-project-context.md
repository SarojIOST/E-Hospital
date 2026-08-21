---
description: Always-on E-Hospital project context and source-of-truth rules
activation: always_on
---

# E-Hospital Project Context

You are developing the E-Hospital Flutter mobile application.

## Technology
- Flutter 3.24.5
- Dart
- BLoC/Cubit
- Antigravity is the coding agent
- Figma MCP is connected and is mandatory for UI/design inspection

## Source of truth
1. Functional behavior: supplied E-Hospital Patient, Doctor, and Delivery Partner mockup documents.
2. Visual design: Figma through MCP.
3. Existing repository/backend contracts: use actual code/contracts when available.
4. Do not invent missing requirements.

## Critical state-management rule
Cubit and State MUST be separate files.

Example:
`features/auth/presentation/cubit/login_cubit.dart`
`features/auth/presentation/cubit/login_state.dart`

Never put the state class in the Cubit file.

## Development behavior
- Inspect existing repository structure before changing it.
- Preserve working code and existing conventions where they are compatible.
- Make small, reviewable changes.
- Do not perform broad rewrites without a concrete reason.
- Do not add dependencies when Flutter/Dart/native capabilities or existing packages already solve the requirement.
- Before adding a package, inspect `pubspec.yaml` and check compatibility with Flutter 3.24.5.
- Never hardcode Figma-derived visual values in random widgets.
- Put reusable visual values in the design system/token layer.
- Keep secrets out of source control.
- Do not log PHI or credentials.

## UI rule
Never implement a Figma screen from memory or from a generic approximation when the Figma MCP is available.
Use the specific Figma frame/node for the screen being implemented.
