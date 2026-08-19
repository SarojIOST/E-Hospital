# Maps and Location — Local Mode

## Current mode

The application must work without live map APIs.

## Local data

Seed:
- patient locations
- doctor locations
- pharmacy locations
- lab locations
- delivery routes
- ambulance routes

## Location service

Define:
LocationService

Current:
LocalLocationService

Future:
RealLocationService

## Local simulation

Support:
- current coordinate
- destination
- route
- ETA
- simulated movement
- status updates

## UI

Use the approved map UI. If a real map SDK is unavailable during local development, use a map placeholder/simulation layer that preserves:
- markers
- route
- bottom sheet
- ETA
- live movement behavior

## Permission testing

Native permission flows can still be tested separately.

## No network dependency

Location-based business logic must be testable with deterministic coordinates.
