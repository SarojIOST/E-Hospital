---
description: Initialize E-Hospital Flutter workspace and audit architecture before coding
---

Perform a read-only project audit first.

1. Read:
   - `docs/ehospital-requirements.md`
   - `.agents/rules/00-project-context.md`
   - `.agents/rules/01-flutter-architecture.md`
   - `.agents/rules/02-figma-mcp-ui.md`
   - `.agents/rules/03-quality-and-security.md`
2. Inspect `pubspec.yaml`, `lib/`, `assets/`, tests, routing, and existing state-management code.
3. Confirm Flutter version and current dependencies.
4. Identify whether the repository already has a feature architecture. Preserve compatible existing structure instead of replacing it.
5. Identify missing Patient, Doctor, and Delivery Partner modules.
6. Verify Figma MCP connectivity.
7. Verify the actual Figma file and list the exact screen/node IDs needed for the first implementation phase.
8. Do not modify production code in this workflow.
9. Produce an audit in `docs/project-audit.md` containing:
   - current architecture
   - proposed architecture
   - dependency risks
   - missing assets/fonts
   - missing Figma mappings
   - implementation order
   - blockers
