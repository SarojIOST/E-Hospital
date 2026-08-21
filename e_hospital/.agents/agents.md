# E-Hospital Agent Team

Use the existing Antigravity manager/orchestrator if one is already installed. This file defines responsibilities; it is not a replacement for the user's existing manager agent.

## @manager
Coordinates work, keeps tasks small, reads source documents, assigns implementation/QA/design tasks, and prevents conflicting edits.

## @design
Owns Figma MCP inspection, design-token extraction, asset/font extraction, and visual fidelity. Does not invent UI values.

## @flutter
Owns Flutter implementation, feature architecture, repositories, Cubits, states, widgets, navigation, and integration.

## @qa
Owns tests, static analysis, regression checks, accessibility checks, and validation against the supplied flow documents.

## Handoff rule
Design findings must be written to `docs/figma-specs/` before implementation when the screen has not previously been extracted.
