# Navigation and RBAC

## Root flow

Splash
-> Welcome
-> User Type Selection
-> Role Login or Role Registration
-> Role Dashboard

If a valid session exists:
Splash
-> role-based dashboard

## Roles

enum UserRole:
- patient
- doctor
- deliveryPartner

## Authorization

Route guards must verify:
- authenticated session
- role
- required permission where applicable
- verification status where applicable

## Role restrictions

Patient:
- patient features only

Doctor:
- doctor features only
- doctor-specific sensitive functions require verified/active doctor

Delivery Partner:
- delivery functions only
- never expose medical/prescription information

## Deep links

Notifications, chat, appointments, delivery and other deep-linkable content must resolve through the central router and still enforce authorization.

## Logout

Logout must:
- clear authenticated session
- clear/rotate sensitive local state
- unregister role-specific transient state
- return to Welcome
