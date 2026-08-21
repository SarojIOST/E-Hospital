---
description: Flutter architecture and BLoC/Cubit rules for E-Hospital
activation: always_on
---

# Flutter Architecture

Use feature-first organization with clear separation of concerns.

Recommended structure:

lib/
  app/
    app.dart
    router/
    theme/
  core/
    constants/
    errors/
    network/
    permissions/
    storage/
    utils/
    design_system/
      tokens/
      theme/
      widgets/
  features/
    auth/
    patient/
    doctor/
    delivery_partner/
    appointments/
    consultation/
    chat/
    pharmacy/
    laboratory/
    prescription/
    medication_delivery/
    notifications/
    ambulance/
    profile/
  shared/
    widgets/
    models/
  main.dart

Each feature should use only the layers it actually needs:

feature/
  data/
    datasources/
    models/
    repositories/
  domain/
    entities/
    repositories/
    usecases/
  presentation/
    pages/
    widgets/
    cubit/
      feature_cubit.dart
      feature_state.dart

## BLoC/Cubit requirements

Use Cubit for focused stateful feature flows.

Required:
- `feature_cubit.dart` contains the Cubit class and event/action methods.
- `feature_state.dart` contains all state classes/state definitions.
- No state classes inside `*_cubit.dart`.
- Prefer immutable state.
- Use explicit loading/success/error/empty states where relevant.
- Do not expose mutable collections.
- Keep API calls out of widgets.
- Cubit calls a repository/use case rather than directly embedding networking where practical.
- Map repository failures to stable application-level failures.

Naming:
- `LoginCubit` / `LoginState`
- `DoctorListCubit` / `DoctorListState`
- `AppointmentCubit` / `AppointmentState`
- `DeliveryDashboardCubit` / `DeliveryDashboardState`

## UI layering

Use:
- Design-system widgets for reusable visual primitives.
- Feature widgets for feature-specific compositions.
- Pages/screens for route-level composition.
- Keep business logic out of build methods.

## Navigation

Centralize route definitions. Do not scatter string route names throughout widgets.

Role-aware routing must support:
- Patient
- Doctor
- Delivery Partner

Authentication state must be handled centrally.

## Mandatory screen directory convention

Every screen MUST have a dedicated folder:

`<ScreenName>/<ScreenName>Screen.dart/<ScreenName>ScreenCubit.dart/<ScreenName>ScreenState.dart`

Example:

```text
Profile/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
└── ProfileScreenState.dart
```

The screen folder must not contain another screen. This convention applies to every screen in all three roles and the shared onboarding flow.
