# UI Testing — Local Database Mode

UI tests must not require internet or backend services.

## Test setup

Each integration/UI test should:
1. Create a clean test database.
2. Seed only required records.
3. Launch the app.
4. Execute flow.
5. Assert UI.
6. Verify database state.
7. Dispose test database.

## Examples

Patient:
- login from local DB
- doctor list from local DB
- request doctor
- appointment from local DB
- chat from local DB
- delivery tracking from local DB

Doctor:
- login
- appointment queue
- patient record
- prescription
- notes
- chat

Delivery:
- online
- delivery request
- accept
- navigation
- cancellation
- completion

Subscription:
- plan selection
- local payment simulation
- entitlement persistence
