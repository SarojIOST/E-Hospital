# Figma Asset & Font Extraction Checklist

Use this only with the connected Figma MCP and the actual E-Hospital Figma file.

## Assets
- [ ] Identify every image/illustration/icon used by the target frame.
- [ ] Check whether it is a Figma asset or a package icon.
- [ ] Export SVG where vector fidelity is required.
- [ ] Export PNG/JPG where raster output is required.
- [ ] Preserve transparency where applicable.
- [ ] Save under the correct `assets/` subfolder.
- [ ] Add assets to `pubspec.yaml`.
- [ ] Verify each file exists and opens.
- [ ] Remove duplicate exports.

## Fonts
- [ ] Inspect exact Figma font family.
- [ ] Inspect every used weight/style.
- [ ] Obtain only fonts that are available for project use/export.
- [ ] Store under `assets/fonts/`.
- [ ] Register in `pubspec.yaml`.
- [ ] Map weights to Flutter `FontWeight`.
- [ ] Confirm rendering against Figma.

## Important
Do not claim that extraction is complete just because Figma MCP returned a font name or asset URL. Confirm the resulting files are present in the Flutter repository.
