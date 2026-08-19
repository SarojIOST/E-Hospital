# Performance — Local Database Mode

## Targets

The product SRS performance targets still apply to the app, but local database performance should be measured separately.

## Local DB

- index common lookup columns
- paginate large lists
- avoid loading all messages at once
- use reactive queries where useful
- use transactions for related writes
- avoid blocking UI thread with heavy processing

## Seed data

Seed enough realistic data to test:
- hundreds/thousands of doctors
- appointments
- chat messages
- notifications
- orders

Do not validate performance using only 5 records.

## Future migration

Do not optimize local architecture in a way that prevents remote repositories/caching later.
