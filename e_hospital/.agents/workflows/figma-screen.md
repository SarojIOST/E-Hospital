---
description: Extract a Figma screen specification and implement it in Flutter
---

Input: `/figma-screen <screen name> <Figma node URL or node id>`

1. Use Figma MCP to inspect only the supplied node.
2. Write `docs/figma-specs/<screen-slug>.md`.
3. Record exact layout, typography, tokens, assets, icons, states, interactions, and responsive behavior.
4. Identify and export/download required assets and fonts when supported by the connected Figma MCP.
5. Verify files exist locally and update `pubspec.yaml`.
6. Implement the screen in Flutter using the existing architecture.
7. If state is needed, create separate:
   - `*_cubit.dart`
   - `*_state.dart`
8. Do not put state classes in Cubit files.
9. Run formatting, analyzer, relevant tests.
10. Compare the screen against the Figma frame and fix visual differences.
11. Report any missing Figma asset/font/export capability instead of substituting silently.
