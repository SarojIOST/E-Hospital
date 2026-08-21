# Recommended E-Hospital Implementation Order

## Phase 0 — Repository audit
- Existing architecture
- Dependencies
- Navigation
- API layer
- BLoC/Cubit conventions
- Figma MCP connection

## Phase 1 — Design foundation
- Figma token extraction
- Fonts
- Images/illustrations/icons
- App theme
- Reusable buttons, fields, cards, dialogs, bottom sheets

## Phase 2 — Shared authentication
- Splash
- Welcome
- User type
- Phone/OTP
- Email/password
- Common registration primitives
- Permissions

## Phase 3 — Patient
- Dashboard
- Doctor discovery
- Doctor profile
- Request
- Consultation
- Chat
- Appointment
- Notifications
- Medication delivery
- Pharmacy

## Phase 4 — Doctor
- Registration
- Home
- Patients
- Patient details
- Prescription
- Notes
- Reports
- Video consultation
- Chat
- Appointment management
- Block date/time
- Labs
- Pharmacy

## Phase 5 — Delivery Partner
- Registration/login
- Availability
- Delivery requests
- Order details
- Navigation
- Cancellation

## Phase 6 — Hardening
- Unit/widget/integration tests
- Flutter analyze
- Accessibility
- Figma parity
- Performance
- Release configuration

Do not implement all phases in one huge generation request. Use small feature slices.
