---
name: flutter-feature
description: Use when creating or changing E-Hospital Flutter features, Cubits, states, repositories, or screens.
---

# Flutter Feature Skill

Use the existing project architecture first.

Rules:
- Flutter 3.24.5 compatibility is mandatory.
- BLoC/Cubit is the state-management approach.
- Cubit and State are separate files.
- API/data logic belongs outside widgets.
- Prefer repository/use-case boundaries where they add meaningful separation.
- Keep widgets focused on rendering and user interaction.
- Add tests for important state transitions.
- Do not introduce a new architecture for a single screen.
