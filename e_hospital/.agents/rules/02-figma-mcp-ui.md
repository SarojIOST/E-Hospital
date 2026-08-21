---
description: Mandatory Figma MCP workflow for all E-Hospital UI work
activation: always_on
---

# Figma MCP UI Rule

Figma MCP is the mandatory visual reference for this application.

## Before implementing a screen

1. Identify the exact Figma page/frame/node.
2. Use Figma MCP metadata first to locate the target node.
3. Use scoped design context for the specific screen/component.
4. Inspect exact:
   - dimensions
   - spacing
   - colors
   - typography
   - font family/weight
   - corner radius
   - shadows
   - borders
   - icons
   - images
   - component states
   - responsive variants
5. Inspect the Figma screenshot only as visual QA/supporting evidence.
6. Do not fetch the whole Figma file when a scoped node is sufficient.

## Design tokens

Create/update:
`lib/core/design_system/tokens/`

At minimum separate:
- colors
- typography
- spacing
- radii
- elevations/shadows
- icon sizing
- component dimensions

Widgets must consume tokens rather than repeating raw Figma values.

## Assets

Before implementing a screen, identify all Figma-used:
- raster images
- SVGs
- illustrations
- icons that are project assets rather than package icons
- animations/video if any

Export/download the assets from Figma when MCP exposes the required export/download operation.
Store them under:
`assets/images/`
`assets/icons/`
`assets/illustrations/`
`assets/animations/`

Update `pubspec.yaml` asset declarations.

Use meaningful, stable filenames. Do not create duplicate copies of the same asset.

## Fonts

Inspect Figma typography and determine the actual font family and weights used.

If the font is available for project use/export, obtain the required font files and store them under:
`assets/fonts/`

Register them in `pubspec.yaml` and create the matching Flutter `TextTheme`.

If Figma uses a font that cannot legally or technically be exported/downloaded, DO NOT substitute silently. Report the exact font name and the missing weight/files.

## Fidelity

Do not approximate a design because it is "close enough".
If an exact value is not available, use the nearest existing design-system token only after flagging the discrepancy.

After implementation:
- compare implementation to the Figma frame
- check text wrapping
- check safe areas
- check keyboard behavior
- check loading/error/empty states
- check device sizes relevant to the design

## Critical limitation

MCP connectivity alone does not prove that assets/fonts have been exported.
Verify that files actually exist in the Flutter repository before declaring asset/font extraction complete.
