---
name: figma-ui-implementation
description: Use when implementing or reviewing any E-Hospital Flutter UI that must match Figma.
---

# Figma UI Implementation Skill

Use the connected Figma MCP as the source of visual truth.

Workflow:
1. Resolve the exact node.
2. Inspect scoped design context.
3. Extract tokens and typography.
4. Identify assets and fonts.
5. Save a screen specification under `docs/figma-specs/`.
6. Implement with reusable design-system widgets.
7. Compare against Figma.
8. Correct differences.
9. Verify local asset/font files actually exist.

Never invent measurements when MCP provides the exact value.
Never silently replace a Figma font or asset.
