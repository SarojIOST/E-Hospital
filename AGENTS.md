# E-Hospital Master Agent Rules

You are managing the E-Hospital Flutter project.

## Read before work
- WORKFLOW.md
- docs/AGENTS.md
- docs/01_PROJECT_REQUIREMENTS.md
- docs/02_ARCHITECTURE.md
- docs/37_LOCAL_DATABASE_SCHEMA.md
- relevant feature docs
- relevant .agents/rules/
- relevant .agents/skills/*/SKILL.md

## Current mode
All functionality must work from the local SQLite database. Prefer Drift unless an existing approved local DB is already in the project.

## One app
One Flutter app serves Patient, Doctor and Delivery Partner through role-based routing and authorization.

## Agent model
Manager delegates to specialist skills. Feature implementation and independent review must be separate.

## Mandatory quality gates
- format
- flutter analyze
- tests
- UI tests
- functional tests
- code review
- Git/PR review
- regression

## Do not
- guess conflicting requirements
- access DB directly from UI
- create separate role apps/databases
- depend on live backend for current implementation
- hardcode secrets
- expose medical/prescription information to delivery partners
- claim tests/review were done when they were not

## Completion report
Every completed task must state:
1. Changed files
2. Database changes
3. Tests executed
4. Analyzer/lint result
5. Review result
6. Remaining issues

## State Management & Architecture Rules
<!-- Note: Every Cubit must strictly maintain logic and state separation across two files -->
- Use Flutter Cubit for state management. Every Cubit MUST be split into TWO separate files: `<feature>_cubit.dart` (Cubit logic) and `<feature>_state.dart` (State classes).

<!-- Note: Common widgets must be placed in lib/shared/presentation/widgets/ for reuse -->
- Design / UI Agent Rule: Always create reusable common components/widgets in `lib/shared/presentation/widgets/` for UI elements that are reused across multiple screens (e.g., buttons, text fields, cards, app bars, avatars, badges, loading indicators, empty states).

<!-- Note: Figma design link MUST be inspected screen-by-screen for every screen before building UI -->
- Figma Screen-by-Screen Design & UI Review Rule: Figma / UI Agent and feature agents MUST inspect and strictly follow the provided Figma design link/URL for EACH AND EVERY INDIVIDUAL SCREEN before writing UI code. Replicate exact screen layouts, dimensions, typography, spacing, colors, corner radius, borders, shadows, icons, visual assets, and interactive component states (default, pressed, focused, disabled, loading, empty, error) for every screen.

<!-- Note: AppStrings MUST organize static string constants screen-by-screen under explicit screen section mark comments -->
- Screen-Wise String Centralization Rule: All user-facing text strings MUST be set in a centralized strings file (`AppStrings`) and organized ON A SCREEN-BY-SCREEN BASIS with explicit screen title mark comments (e.g. `// ── Welcome Screen ──`, `// ── Patient Dashboard Screen ──`, `// ── Doctor Dashboard Screen ──`, `// ── Subscription Screen ──`). Hardcoding text strings directly in screen or widget files is strictly prohibited.

<!-- Note: All icons, images, and vectors exported from Figma must be consumed via AppAssets -->
- Figma Asset Export Rule: Export all visual assets (icons, images, vectors, logos) directly from Figma into `assets/images/`, `assets/icons/`, or `assets/vectors/` and consume them using centralized asset path constants (`AppAssets` / `AppIcons` / `AppImages`).
