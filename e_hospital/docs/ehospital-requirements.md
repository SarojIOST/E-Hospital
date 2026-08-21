# E-Hospital Requirements Baseline

## Source documents reviewed

1. Patient flow document
2. Doctor flow document
3. Delivery Partner flow document
4. Existing `Admin-MD-Claude` package containing project rules, skills, prompts, Figma workflow, testing standards, and MCP configuration

## Patient flow

The patient document defines:
- Splash
- Welcome / Sign In / Join Now
- User type selection
- Phone/OTP login
- Email/password login
- Profile setup / Join the Community
- Location permission
- Patient Dashboard
- Ambulance Request
- Location Selection
- Choose Doctor Type
- Doctor List
- Doctor Profile
- Doctor Detail after acceptance
- Video Consultation
- Chat
- Schedule Booking
- Schedule Confirmation
- Appointment Success
- Hamburger / Side Menu
- My Chats
- Chat Detail
- Notifications
- Appointments
- Medication Delivery
- Pharmacy Near You

The source specifies dashboard quick actions, active doctors, recent activities, bottom navigation, ambulance and connect-to-doctor FABs, appointment tabs, medication delivery tracking, and pharmacy discovery. It also states that OTP is 5-digit, time-based, has expiry/resend handling, and brute-force attempts should be prevented.

## Doctor flow

The doctor document defines:
- Splash
- Welcome / Sign In / Join Now
- User type selection
- Phone/OTP login
- Email/password login
- Doctor registration:
  - Basic details
  - Professional details
  - Practice details
  - Location permission
- Doctor Home
- Appointments
- Patients
- Patient Details
- Prescription
- Notes
- Video Call
- Consultation Notes
- Reports
- Chats
- Block Date / Time
- Notifications
- Labs Near You
- Lab Details
- Share Test
- Test Shared Success
- Pharmacy Near You
- Pharmacy Details
- Share Prescription
- Prescription Shared Success

## Delivery Partner flow

The delivery partner document defines:
- Splash
- Welcome / Sign In / Join Now
- User type selection
- Phone/OTP login
- Email/password login
- Profile setup / Join the Community
- Location permission
- Delivery Dashboard
- Order Details
- Navigation / Direction
- Cancel Delivery after acceptance

Delivery dashboard includes online/offline availability, delivery request cards, accept/reject actions, status indicators, and order details. Navigation includes current location, destination marker, route path, live location, ETA, and expandable order details.

## Architecture translation from the supplied admin project

The supplied admin project uses:
- Atomic Design
- Feature-based folders
- Typed API layer
- Hooks for server state
- Strong validation
- Figma-derived design tokens
- Responsive design
- Accessibility
- E2E tests
- Small, reviewable implementation tasks
- Figma extraction before implementation

For Flutter, these principles become:
- `core/design_system` for tokens and reusable UI
- `core/network` for API infrastructure
- `core/router` for navigation
- `core/storage` for local/session storage
- `features/<feature>` for business modules
- `presentation/widgets` for feature-aware reusable UI
- BLoC/Cubit for state
- repositories/services for data access
- widget tests + Cubit tests + integration tests for critical flows

## Do not silently invent

If the source documents do not define:
- endpoint paths
- request/response JSON
- exact colors
- exact typography
- font family
- icon assets
- image assets
- animation values
- spacing
- Figma node IDs
- exact navigation transition behavior

then inspect the existing repository, backend contract, or Figma MCP. If still unavailable, flag the gap instead of guessing.
