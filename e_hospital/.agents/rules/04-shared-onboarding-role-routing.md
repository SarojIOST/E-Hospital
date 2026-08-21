---
description: Shared E-Hospital onboarding and role-based routing rules
activation: always_on
---

# Shared Onboarding + Role Separation

The E-Hospital app has THREE roles:
- Patient
- Doctor
- Delivery Partner

## Mandatory common flow

All three roles MUST use the same initial onboarding/authentication flow and the same shared UI components where the source documents define the same behavior:

```text
Splash
  -> Overview / Welcome
  -> User Type Selection
  -> Login OR Signup
  -> role-specific post-auth flow
```

The supplied documents call the second screen `Welcome Screen (Sign In / Join Now)`. In product discussions this may be called `Overview`; treat Overview/Welcome as the same shared screen unless Figma explicitly defines a separate screen.

### Shared screens
1. Splash
2. Overview / Welcome
   - Sign In
   - Join Now
3. User Type Selection
   - Patient
   - Doctor
   - Delivery Partner
4. Login
   - OTP/phone path
   - Email/password path
5. Signup entry and shared authentication shell

The source documents explicitly show User Type Selection being used for both Sign In and Join Now, then routing into the selected role's login or registration flow.

## Role-specific routing

After the common authentication boundary, DO NOT mix role screens.

```text
Patient
  common onboarding/auth
  -> Patient profile/signup completion
  -> Patient dashboard
  -> Patient-only modules

Doctor
  common onboarding/auth
  -> Doctor registration completion
  -> Doctor home
  -> Doctor-only modules

Delivery Partner
  common onboarding/auth
  -> Delivery Partner profile/signup completion
  -> Delivery dashboard
  -> Delivery-only modules
```

## Architecture

Shared feature:
`features/auth/`

Recommended shared screens:
`features/auth/presentation/pages/splash_page.dart`
`features/auth/presentation/pages/welcome_page.dart`
`features/auth/presentation/pages/user_type_selection_page.dart`
`features/auth/presentation/pages/login_page.dart`
`features/auth/presentation/pages/otp_verification_page.dart`
`features/auth/presentation/pages/signup_page.dart`

Role features:
`features/patient/`
`features/doctor/`
`features/delivery_partner/`

Role registration can branch after User Type Selection while retaining the shared auth shell/components. Doctor registration is explicitly multi-step in the source: Basic Details -> Professional Details -> Practice Details -> Location Permission.

## Do not duplicate common screens

Do NOT create:
- patient_login_page.dart
- doctor_login_page.dart
- delivery_login_page.dart

unless Figma or a functional requirement proves a genuinely different screen. The default is one shared Login screen driven by the selected role.

Likewise, common Splash, Welcome/Overview, and User Type Selection must not be duplicated per role.

## Role isolation

Use an authenticated role/session state to select the role route. Role-specific pages must not import unrelated role presentation widgets. Shared core/auth components may be reused by all roles.

## Source fidelity

Patient, Doctor, and Delivery Partner documents all define the same initial sequence: Splash -> Welcome -> User Type Selection -> Login/Registration. The role-specific behavior begins after this shared boundary.
