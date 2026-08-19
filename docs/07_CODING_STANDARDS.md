# Dart and Flutter Coding Standards

## General

- Use null safety.
- Prefer small, focused classes.
- Prefer composition.
- Avoid magic numbers.
- Avoid duplicated business logic.
- Use meaningful names.
- Keep widgets small.
- Keep methods focused.

## Naming

Classes: PascalCase
Variables/functions: camelCase
Constants: lowerCamelCase or project-approved convention
Files: snake_case

## Widgets

Prefer:
- const constructors where possible
- immutable widget configuration
- extracted reusable widgets
- builders for large lists

Avoid:
- huge build methods
- API calls inside build()
- business logic inside UI widgets
- unnecessary StatefulWidget

## Async

- Handle loading/error states.
- Do not update disposed UI state.
- Handle cancellation/retry where appropriate.
- Avoid unawaited futures unless intentionally documented.

## Logging

Use project logging abstraction.

Do not log:
- passwords
- OTP
- access tokens
- medical records
- prescription content
- private chat content
- payment secrets

## Dependencies

Before adding a package:
1. Check if Flutter/Dart already supports the requirement.
2. Check existing project dependencies.
3. Confirm package maintenance/compatibility.
4. Confirm license/security impact.
5. Get architecture approval for major dependencies.

## Refactoring

Do not combine unrelated refactoring with feature PRs unless required.
