# UI/Figma Rules
- Approved Figma is the visual source of truth.
<!-- Note: Every screen must be inspected against the Figma design link/URL -->
- Inspect and review the shared Figma link/node for EACH AND EVERY INDIVIDUAL SCREEN before implementing any UI component or screen.
- Match typography, spacing, colors, radius, icons, assets, and component states exactly as designed.
- Implement loading, empty, error, disabled and selected states.
- Test small phone, large phone and tablet layouts where applicable.
- Reuse shared components in `lib/shared/presentation/widgets/`.

### Screen-Wise String Centralization Rule
<!-- Note: AppStrings static constants must be organized under screen-title section mark comments -->
- Create and use `AppStrings` (`lib/app/constants/app_strings.dart`) with static string constants organized ON A SCREEN-BY-SCREEN BASIS under explicit screen title mark comments (e.g. `// ── Welcome Screen ──`, `// ── Patient Dashboard Screen ──`).
- Hardcoding string literals directly in UI widgets is prohibited.

### Figma Asset Export Rule
- Export all assets (icons, images, vectors, logos) from Figma and place them in `assets/images/`, `assets/icons/`, or `assets/vectors/`.
- Access all exported assets via centralized asset constants (`AppAssets` / `AppIcons` / `AppImages`).

### Reusable UI Components Rule
The UI/Design agent must extract and build reusable common components/widgets in `lib/shared/presentation/widgets/` for any UI elements that are reused across multiple screens (e.g., buttons, text fields, cards, app bars, avatars, badges, loading indicators, empty states).
