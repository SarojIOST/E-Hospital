# E-Hospital Agent Instructions — Local Database Mode

You are working on the E-Hospital Flutter mobile application.

## Current implementation mode

ALL functionality must currently work from the local database.

Do not require a live backend, WebSocket server, payment provider, push provider, or external map API for normal development and automated testing.

## Read first

1. 00_README.md
2. 01_PROJECT_REQUIREMENTS.md
3. 02_ARCHITECTURE.md
4. 03_PROJECT_STRUCTURE.md
5. 04_AGENT_SYSTEM.md
6. 06_FIGMA_UI_RULES.md
7. 07_CODING_STANDARDS.md
8. 09_NAVIGATION_RBAC.md
9. Feature-specific requirement file
10. 30_DEFINITION_OF_DONE.md

## Database

Use one shared local SQLite database, preferably through Drift.

UI must never directly access database tables.

Use:
Presentation -> Domain -> Repository Interface -> Local Repository -> DAO -> Drift/SQLite

## Persistence

Do not implement core functionality with only hardcoded arrays or in-memory state.

Data must persist across app restart.

## Demo/simulation

Server-dependent functionality may be simulated locally, but simulation must be behind an interface and persist resulting business state.

Examples:
- LocalOtpService
- LocalVideoCallService
- LocalNotificationService
- LocalPaymentService
- LocalLocationService

## Security

Use synthetic/demo healthcare data only.

Never expose medical/prescription data to Delivery Partners.

Never hardcode real secrets.

## Git/quality

Before PR:
- dart format --set-exit-if-changed .
- flutter analyze
- flutter test
- relevant integration/UI tests
- inspect git diff

## Architecture

Do not:
- create separate apps per role
- create separate databases per role
- access Drift directly from widgets
- introduce a second state-management architecture
- introduce live APIs as a prerequisite
- silently change approved requirements

## Future backend

Keep repository interfaces and domain logic backend-independent so local repositories can later be replaced by remote/hybrid implementations.

## Production safety

Development-only:
- demo credentials
- local OTP overrides
- fake payment
- mock video
- database reset
- seeded demo data

must be isolated and must not accidentally be enabled in production.

## State Management & Reusable Components Rules

1. **Cubit File Structure**: Every Cubit MUST be created using two separate files:
   -  (Cubit implementation)
   -  (State class definitions)

2. **Design Agent Reusable Widgets Rule**: Always create reusable common components/widgets in  for elements shared or reused across multiple widgets/screens (e.g., , , , , , , , ).
