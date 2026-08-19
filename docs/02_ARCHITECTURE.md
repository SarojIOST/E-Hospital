# Flutter Architecture — Local Database First

## Current architecture

For the current phase:

Presentation
-> State Management
-> Domain
-> Repository Interface
-> Local Repository
-> Drift/SQLite

The UI must never directly access Drift database tables.

## Data layer

Use:
- Drift database
- DAOs
- local models/tables
- repository implementations

## Domain layer

Contains:
- entities
- repository contracts
- use cases
- business rules

The Domain layer must not import Drift.

## Future-ready repository design

Example:

```text
DoctorRepository
  getDoctors()
  getDoctorById()
  requestConsultation()
```

Current implementation:

```text
LocalDoctorRepository
  -> DoctorDao
  -> Drift
```

Future implementation:

```text
RemoteDoctorRepository
  -> API
```

or:

```text
HybridDoctorRepository
  -> Local DAO
  -> Remote API
```

## Local database rules

- Use transactions for multi-table operations.
- Add indexes for frequently queried fields.
- Use foreign keys/relationships where appropriate.
- Keep schema migrations versioned.
- Never clear the database automatically during normal app updates.
- Seed only when database is first created or explicitly reset.
- Do not use in-memory lists as the primary persistence layer.

## State management

Database streams can drive reactive UI where useful.

Example:
- appointment list observes local table
- chat list observes local messages
- notification count observes local notifications
- delivery status observes local delivery order

## Error states

Handle:
- database read failure
- database write failure
- migration failure
- invalid local data
- missing record
- duplicate record
- transaction failure

## Database testability

Use a temporary/in-memory database for repository tests where practical.
