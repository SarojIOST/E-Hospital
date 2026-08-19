# Authentication — Local Database Mode

## Local users

Create seeded demo users for:
- Patient
- Doctor
- Delivery Partner

## Login

Phone/OTP:
- verify against local user record
- use local OTP service

Email/password:
- verify against local demo credentials

For development, passwords may be represented using an approved local test-only mechanism. Never ship real production credentials or plain-text passwords.

## Local OTP

Use a LocalOtpService.

It should support:
- generated OTP
- expiry
- attempt count
- resend cooldown
- lockout
- test override only in controlled test environment

Never log OTP in production builds.

## Session

Persist:
- user ID
- role
- authentication state
- expiry if applicable

Use secure storage for session tokens/credentials where appropriate, while the user profile/business data stays in SQLite.

## Registration

Registration writes to local database and should survive app restart.

## Demo reset

Provide a development-only reset function:
- clear demo user/session data
- reseed database
- restore default test state
