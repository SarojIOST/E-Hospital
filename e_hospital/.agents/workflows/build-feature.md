---
description: Build one E-Hospital feature in small, testable slices
---

Input: `/build-feature <feature>`

1. Read the supplied flow requirements for the feature.
2. Inspect the existing repository before changing files.
3. Identify the exact Figma frames required.
4. Extract Figma specs before UI implementation.
5. Implement data/domain/presentation layers only where needed.
6. Create separate Cubit and State files.
7. Add tests for important state transitions and user interactions.
8. Run `dart format`, `flutter analyze`, and relevant tests.
9. Do not modify unrelated features.
10. Report files changed, tests run, Figma frames checked, and remaining gaps.
