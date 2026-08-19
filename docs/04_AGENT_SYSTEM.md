# AI Agent Operating System — Local Database Mode

## Current mode

The entire mobile application is currently **local-database driven**.

Agents must not wait for backend APIs to implement functionality.

## Local-first implementation rule

For every feature:
1. Define domain entities.
2. Define repository interface.
3. Define local Drift tables.
4. Define DAO.
5. Implement local repository.
6. Seed realistic data.
7. Implement UI.
8. Implement business rules.
9. Add UI tests.
10. Add functional tests.

## No fake in-memory persistence

Do not implement a feature using only:
- static arrays
- hardcoded lists
- singleton mutable objects
- temporary maps

These may be used only as test fixtures or seed input.

## API placeholders

If a future API is required, create an interface and a local implementation now.

Do not add unnecessary API calls just to mimic a backend.

## Simulated functionality

Features that normally require a server must have deterministic local behavior:
- OTP
- notifications
- chat
- consultation requests
- appointment acceptance
- delivery assignment
- ambulance status
- subscription/payment
- video call state

Mark simulated services with clear names such as:
- LocalOtpService
- LocalNotificationService
- LocalVideoCallService
- LocalPaymentService

## Demo mode

Provide a controlled local demo mode rather than hidden magic behavior.

Demo data must be resettable.

## Manager Agent

The Manager must ensure no feature agent introduces:
- direct HTTP dependencies
- backend-only blockers
- direct Drift access from UI
- duplicate databases
- duplicate seed systems
