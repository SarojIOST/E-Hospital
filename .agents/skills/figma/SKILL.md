# Figma UI Skill

## Purpose
Inspect approved Figma designs and translate them into responsive, reusable Flutter UI while preserving visual states.

## Required workflow
1. Read AGENTS.md.
2. Read applicable rules under .agents/rules/.
3. Read relevant E-Hospital documentation.
<!-- Note: Inspect shared Figma design link for each screen -->
4. Read and inspect the shared Figma URL link for EACH AND EVERY INDIVIDUAL SCREEN to mirror exact layouts, dimensions, typography, colors, assets, and component states.
<!-- Note: Export visual assets to assets/ directories -->
5. Export visual assets (icons, illustrations, vectors, images) from Figma into `assets/images/`, `assets/icons/`, or `assets/vectors/` and configure `AppAssets`/`AppIcons`/`AppImages`.
<!-- Note: Define static strings in AppStrings grouped by screen-title section mark comments -->
6. Define all UI text strings in `AppStrings` (`lib/app/constants/app_strings.dart`) organized ON A SCREEN-BY-SCREEN BASIS under explicit screen title header comments. No hardcoded string literals in UI widgets.
7. Create/reuse common components in `lib/shared/presentation/widgets/`.
8. Inspect existing implementation before changing it.
9. Create a small implementation plan.
10. Implement assigned scope mirroring Figma designs 1-to-1.
11. Add/update tests.
12. Run formatting and analyzer checks.
13. Report changed files, tests and remaining issues.

## Local-first requirement
Current project phase uses SQLite/local data. Do not block implementation on a backend service.

## Completion
Do not declare completion unless the implementation and required checks were actually performed.
