---
name: qa
description: Use when validating E-Hospital Flutter features before considering them complete.
---

# QA Skill

Validate against both:
- supplied E-Hospital flow documents
- actual Figma screen specifications

Run:
- dart format
- flutter analyze
- relevant unit tests
- relevant widget tests
- integration tests where available

Check:
- state transitions
- loading/error/empty states
- navigation
- permissions
- safe areas
- responsive layout
- accessibility
- sensitive-data logging
- Figma parity
