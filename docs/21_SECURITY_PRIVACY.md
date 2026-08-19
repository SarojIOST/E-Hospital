# Security and Privacy — Local Database Mode

## Local database

Use SQLite through Drift.

Protect:
- session-related values
- sensitive identifiers
- healthcare data

## Development data

Only synthetic/demo healthcare data should be used in local development.

Do not use real patient medical records in the local database.

## Logging

Never log:
- passwords
- OTP
- tokens
- medical records
- prescription contents
- private messages

## Delivery restriction

Local seed data must also enforce the rule that Delivery Partners cannot query prescription/medical-record tables through application repositories.

## Future production

When remote services are introduced, retain:
- RBAC
- TLS
- authorization
- audit
- secure file access
- backend enforcement
