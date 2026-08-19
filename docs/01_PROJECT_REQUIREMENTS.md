# Project Requirements — Local Database Phase

## Current development mode

For the current implementation phase, **all E-Hospital functionality must work from the local database**.

Do not require a live backend/API to demonstrate or test the application.

The application must be designed so the local data layer can later be replaced/extended with REST/WebSocket services without rewriting the Presentation or Domain layers.

## Local-first rule

All screens and flows must:
- read from local database
- write changes to local database
- support realistic seeded data
- work without internet
- preserve state after app restart
- expose repository interfaces rather than database implementation details

## Temporary local implementations

The following may be simulated locally:
- OTP verification
- authentication/session
- doctor approval status
- chat
- video call state
- notifications
- appointment availability
- ambulance tracking
- delivery tracking
- maps/routes/ETA
- prescription sharing
- pharmacy/lab interactions
- subscription selection
- payment success/failure states

Simulation must be clearly isolated behind interfaces.

## Recommended local database

Use **SQLite through Drift** as the default local database implementation unless the existing project already has an approved local database technology.

Reasons:
- relational data fits healthcare relationships
- transactions
- type-safe queries
- migrations
- testability
- reactive streams
- easy future repository replacement

Do not store large binary files directly in SQLite unless required. Store file metadata/path and use application storage for files.

## Local-only acceptance

A tester must be able to:
1. Install the app.
2. Launch without internet.
3. Sign in using seeded/demo credentials or local OTP mode.
4. Use Patient, Doctor and Delivery Partner flows.
5. Create/update records.
6. Kill/restart the app.
7. See persisted data.
8. Execute UI and functional tests without a server.

## Future migration

The repository contracts must not depend on Drift APIs.

Target:

Presentation
-> Domain Use Case
-> Repository Interface
-> Local Repository

Later:

Presentation
-> Domain Use Case
-> Repository Interface
-> Remote/Local Repository

or:

Presentation
-> Domain Use Case
-> Repository Interface
-> Local Cache + Remote Data Source

Do not build direct SQLite access inside widgets/controllers.
