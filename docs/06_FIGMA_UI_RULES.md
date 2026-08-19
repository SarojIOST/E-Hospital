# Figma to Flutter Rules

## Source

Approved Figma is the primary UI reference.

## Required checks

For each screen verify:
- dimensions
- spacing
- typography
- font weight
- color
- corner radius
- border
- shadow
- icons
- images
- component states
- selected/unselected states
- disabled states
- scrolling
- bottom sheets
- dialogs
- navigation
- keyboard behavior

## Responsive behavior

Validate:
- small iPhone
- large iPhone
- iPad/tablet
- Android phone

Do not blindly copy absolute pixel positions. Preserve the visual relationship while using responsive Flutter constraints.

## Reusable components

Extract repeated:
- buttons
- text fields
- cards
- app bars
- chips
- tabs
- radio/checkbox controls
- bottom sheets
- empty states
- error states

## UI state completeness

Every interactive component should define:
- default
- pressed
- focused
- disabled
- loading
- selected
- error where relevant

## Attached subscription UI

Subscription screen includes:
- Choose Your Subscription Plan
- Monthly/Yearly toggle
- Basic
- Standard
- Premium
- Family
- Standard marked Most Popular
- plan selection indicator
- plan CTA
- certified doctors/security information
- Continue
- Skip for now

Do not replace the approved visual design with a generic subscription screen.

## Common Reusable Components Standard
<!-- Note: Extract reusable common components across screens into lib/shared/presentation/widgets/ -->
The UI/Design agent must create common reusable components in `lib/shared/presentation/widgets/` for widgets used across screens (e.g., buttons, text fields, cards, app bars, avatars, badges, loading indicators, empty states).

## Figma Screen-by-Screen Design Review & Link Rule
<!-- Note: Check and inspect the shared Figma design URL link for each individual screen before writing code -->
- The Figma / UI agent and feature agents MUST inspect and review the shared Figma design URL link for EACH AND EVERY INDIVIDUAL SCREEN before implementing any UI screen or feature.
- All screens must mirror the shared Figma design 1-to-1 in layout, typography, dimensions, spacing, colors, icons, images, and interactive component states.

## Screen-Wise Centralized String Management (AppStrings)
<!-- Note: Strings must be flat static constants in AppStrings grouped under explicit screen section mark comments -->
- All text strings rendered in screens, dialogs, bottom sheets, buttons, and widgets MUST be defined in `lib/app/constants/app_strings.dart` and organized ON A SCREEN-BY-SCREEN BASIS with explicit screen title mark comments (e.g. `// ── Welcome Screen ──`, `// ── Patient Dashboard Screen ──`, `// ── Doctor Dashboard Screen ──`).
- Never hardcode string literals inside Flutter screen or component files.

## Figma Asset Export Standard (AppAssets)
<!-- Note: Export icons, images, and vectors from Figma into assets/ and reference via AppAssets -->
- Icons, illustrations, logos, and vector assets MUST be exported directly from Figma and saved into `assets/images/`, `assets/icons/`, or `assets/vectors/`.
- Assets must be accessed via centralized asset constants (`AppAssets`, `AppIcons`, `AppImages`) rather than magic string paths.
