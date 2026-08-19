# API and Repository Rules — Local Database Phase

## Current rule

Do not require live REST APIs.

Repository contracts are still required so the data source can change later.

## Repository architecture

```text
UI
 -> State
 -> Use Case
 -> Repository Interface
 -> Local Repository
 -> DAO
 -> Drift
 -> SQLite
```

## Future architecture

```text
UI
 -> State
 -> Use Case
 -> Repository Interface
 -> Remote/Local Repository
 -> API / Cache / Drift
```

## Local repositories

Recommended:
- LocalAuthRepository
- LocalPatientRepository
- LocalDoctorRepository
- LocalAppointmentRepository
- LocalPrescriptionRepository
- LocalChatRepository
- LocalNotificationRepository
- LocalDeliveryRepository
- LocalPharmacyRepository
- LocalLabRepository
- LocalAmbulanceRepository
- LocalSubscriptionRepository

## No direct DB access

Widgets, pages and controllers must not query Drift tables directly.

## API-ready DTOs

Keep local database models separate from future API DTOs.

## Sync-ready design

Where appropriate, include:
- id
- createdAt
- updatedAt
- deletedAt nullable
- syncStatus
- remoteId nullable

Do not implement synchronization until required.

## Offline behavior

All current functionality should work offline.
