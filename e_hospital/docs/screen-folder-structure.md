# E-Hospital Screen Folder Structure

This is a mandatory project convention.

Every screen is isolated in its own folder and follows:

```text
Profile/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
└── ProfileScreenState.dart
```

The same convention applies to **every screen in the application**, including common onboarding/authentication screens and all Patient, Doctor, and Delivery Partner screens.

## Root structure

```text
lib/
├── app/
│   ├── App.dart
│   ├── AppRouter.dart
│   └── AppTheme.dart
│
├── core/
│   ├── constants/
│   ├── design_system/
│   │   ├── tokens/
│   │   ├── theme/
│   │   └── widgets/
│   ├── errors/
│   ├── network/
│   ├── permissions/
│   ├── storage/
│   └── utils/
│
├── features/
│   ├── auth/
│   │   └── presentation/
│   │       └── screens/
│   │           ├── Splash/
│   │           │   ├── SplashScreen.dart
│   │           │   ├── SplashScreenCubit.dart
│   │           │   └── SplashScreenState.dart
│   │           ├── Overview/
│   │           │   ├── OverviewScreen.dart
│   │           │   ├── OverviewScreenCubit.dart
│   │           │   └── OverviewScreenState.dart
│   │           ├── UserSelection/
│   │           │   ├── UserSelectionScreen.dart
│   │           │   ├── UserSelectionScreenCubit.dart
│   │           │   └── UserSelectionScreenState.dart
│   │           ├── Login/
│   │           │   ├── LoginScreen.dart
│   │           │   ├── LoginScreenCubit.dart
│   │           │   └── LoginScreenState.dart
│   │           ├── OTPVerification/
│   │           │   ├── OTPVerificationScreen.dart
│   │           │   ├── OTPVerificationScreenCubit.dart
│   │           │   └── OTPVerificationScreenState.dart
│   │           └── Signup/
│   │               ├── SignupScreen.dart
│   │               ├── SignupScreenCubit.dart
│   │               └── SignupScreenState.dart
│   │
│   ├── patient/
│   │   └── presentation/screens/
│   │       ├── PatientDashboard/
│   │       │   ├── PatientDashboardScreen.dart
│   │       │   ├── PatientDashboardScreenCubit.dart
│   │       │   └── PatientDashboardScreenState.dart
│   │       ├── DoctorList/
│   │       ├── DoctorProfile/
│   │       ├── DoctorDetails/
│   │       ├── AmbulanceRequest/
│   │       ├── LocationSelection/
│   │       ├── VideoConsultation/
│   │       ├── Chat/
│   │       ├── ScheduleBooking/
│   │       ├── ScheduleConfirmation/
│   │       ├── AppointmentSuccess/
│   │       ├── Appointments/
│   │       ├── MedicationDelivery/
│   │       └── PharmacyNearYou/
│   │
│   ├── doctor/
│   │   └── presentation/screens/
│   │       ├── DoctorRegistrationBasicDetails/
│   │       ├── DoctorRegistrationProfessionalDetails/
│   │       ├── DoctorRegistrationPracticeDetails/
│   │       ├── DoctorHome/
│   │       ├── Appointments/
│   │       ├── Patients/
│   │       ├── PatientDetails/
│   │       ├── Prescription/
│   │       ├── Notes/
│   │       ├── VideoCall/
│   │       ├── ConsultationNotes/
│   │       ├── Reports/
│   │       ├── Chats/
│   │       ├── BlockDateTime/
│   │       ├── Notifications/
│   │       ├── LabsNearYou/
│   │       ├── LabDetails/
│   │       ├── ShareTest/
│   │       ├── TestSharedSuccess/
│   │       ├── PharmacyNearYou/
│   │       ├── PharmacyDetails/
│   │       ├── SharePrescription/
│   │       └── PrescriptionSharedSuccess/
│   │
│   └── delivery_partner/
│       └── presentation/screens/
│           ├── DeliveryDashboard/
│           ├── OrderDetails/
│           ├── Navigation/
│           └── CancelDelivery/
│
└── shared/
    ├── models/
    └── widgets/
```

The exact screen list must be reconciled with the actual Figma file and the supplied Patient, Doctor, and Delivery Partner source documents. Do not invent screens that are not supported by either source.

## Critical rule

Do not create a flat structure such as:

```text
screens/
├── ProfileScreen.dart
├── ProfileScreenCubit.dart
├── ProfileScreenState.dart
├── LoginScreen.dart
├── LoginScreenCubit.dart
└── ...
```

Use one folder per screen.
