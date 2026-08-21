---
description: Create one E-Hospital screen using the mandatory screen folder and Cubit/State file convention
---

Input: `/create-screen <ScreenName> <feature> <Figma node>`

Create exactly:

```text
<ScreenName>/
├── <ScreenName>Screen.dart
├── <ScreenName>ScreenCubit.dart
└── <ScreenName>ScreenState.dart
```

Rules:
1. Use PascalCase exactly as the screen name.
2. Do not use snake_case for these screen files.
3. Do not combine Cubit and State.
4. Inspect the supplied Figma node through Figma MCP before UI implementation.
5. Extract required assets/fonts when available.
6. Keep screen-specific widgets in `<ScreenName>/widgets/`.
7. Run formatting, analyzer, and relevant tests.
