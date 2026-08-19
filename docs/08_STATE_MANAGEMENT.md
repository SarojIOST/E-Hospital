# State Management Rules

Use the project-approved state management solution consistently.

## State categories

### View state
- loading
- loaded
- empty
- error

### Form state
- field values
- validation
- submission
- server validation

### Session state
- authenticated
- role
- token state
- session expiration

### Realtime state
- connection
- reconnecting
- connected
- disconnected
- unread count

### Domain state
- appointments
- requests
- orders
- delivery
- prescriptions

## Rules

- Keep server state separate from temporary UI state.
- Avoid global mutable state.
- Do not store sensitive data unnecessarily.
- Cancel/ignore stale requests when required.
- Make state transitions explicit for realtime flows.

## Two-File Cubit Standard
Every Cubit in this codebase must be split into two separate files:
1.  - Contains the Cubit class implementation.
2.  - Contains the abstract State class and state subclasses.
