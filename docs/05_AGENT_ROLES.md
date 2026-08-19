# Agent Roles — Local Database Mode

## Database Agent
Owns:
- Drift schema
- tables
- DAOs
- migrations
- seed data
- database utilities
- database tests

## API Agent
During local phase:
- defines future repository/API contracts
- does not block feature implementation
- does not require live backend

## Auth Agent
Uses local authentication/session storage.

## Patient Agent
Uses local patient/doctor/appointment/prescription/delivery data.

## Doctor Agent
Uses local doctor/patient/appointment/prescription/notes/report data.

## Delivery Agent
Uses local orders, delivery status, partner data and simulated location updates.

## Realtime Agent
Uses local realtime simulation and persistent chat messages.

## Maps Agent
Uses local coordinates/routes or deterministic mock route data until real map services are connected.

## Subscription Agent
Uses local plan and entitlement simulation. It must clearly separate UI state from future store/backend entitlement validation.

## Notification Agent
Stores notifications locally and simulates notification events.

## QA Agent
Tests the complete app with no network dependency.

## Git/Code Quality/PR/UI Test/Functional Test agents
Same responsibilities as normal development, but test against the local database implementation.
