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
- Use Flutter Cubit for state management. Every Cubit MUST be split into TWO separate files:  (Cubit logic) and  (State classes).
- Design / UI Agent Rule: Always create reusable common components/widgets in  for UI elements that are reused across multiple screens (e.g. , , , , , , , ).
