# CI/CD and Release — Local Database Phase

## CI

CI must be able to build and test without backend services.

Pipeline:
1. checkout
2. Flutter setup
3. dependencies
4. format check
5. analyze
6. unit tests
7. widget tests
8. integration tests using test DB
9. build

## Environment

Use:
- local development
- test database
- demo/seed database

Do not require production API credentials for ordinary CI.

## Release note

The local-only implementation is a development/testing phase. Production release must not accidentally ship:
- demo credentials
- development OTP bypass
- fake payment entitlement
- debug database reset
- mock video implementation where real video is required
- local-only notification assumptions
