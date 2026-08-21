# E-Hospital Complete Flow Coverage

This is the mandatory implementation coverage matrix derived from the supplied Patient, Doctor, and Delivery Partner mockup documents.

## Global rule
All three roles share the same initial application flow:

Splash → Overview/Welcome → Sign In or Join Now → User Type Selection → role-aware Login/Signup → role-specific post-authentication flow.

The role selection must not create three copies of Splash, Overview/Welcome, or the common authentication UI. These are shared features. After authentication/onboarding handoff, screens become role-specific.

## Common screens
Every common screen follows the same folder convention:

`<ScreenName>/`
- `<ScreenName>Screen.dart`
- `<ScreenName>ScreenCubit.dart`
- `<ScreenName>ScreenState.dart`

Common:
- Splash
- Overview/Welcome
- UserSelection
- Login
- OTPVerification
- Signup/ProfileSetup where the design is shared
- LocationPermission when the exact UI is shared

If a screen is a native OS permission dialog rather than an app screen, do not create a fake Flutter screen; implement the permission request/service and the app's allow/deny handling.

## Patient coverage
From the supplied Patient document:
- Splash
- Welcome
- User Type Selection
- Login with OTP
- OTP Verification
- Login with Email
- Profile Setup / Join the Community
- Location Access Permission
- Patient Dashboard/Home
- Ambulance Request
- Location Selection
- Choose Doctor Type popup/bottom sheet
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
- Appointments (Upcoming/Past/Completed)
- Medication Delivery
- Pharmacy Near You

Patient behaviors that must work:
- successful login routes to Patient Home
- successful signup + permission handling routes to Patient Home
- denied location keeps app usable with limited location-dependent functionality
- location selection updates location-dependent content
- doctor type selection filters/opens Doctor List
- doctor request can transition to accepted state
- accepted doctor exposes Call/Message/Schedule
- video call supports ringing/connected/ended states
- chat sends/receives and preserves conversation history
- booking requires date + available time slot
- confirmation creates appointment
- success returns to dashboard/appointments
- appointment cancellation path must be preserved where shown
- hamburger menu routes to secondary screens
- logout clears session and returns to shared Welcome/Overview flow
- notifications deep-link to the related screen when supported by notification type
- medication delivery shows tracking/status information
- pharmacy selection supports prescription sharing flow

## Doctor coverage
From the supplied Doctor document:
- Splash
- Welcome
- User Type Selection
- Login with OTP
- OTP Verification
- Login with Email
- Doctor Registration - Basic Details
- Doctor Registration - Professional Details
- Doctor Registration - Practice Details
- Location Permission
- Doctor Home/Dashboard
- Appointments
- Patients
- Patient Details
- Prescription
- Notes list/detail/add where enabled
- Video Call
- Consultation Notes
- Reports
- Chats
- Block Date/Time
- Block confirmation
- Block success
- Notifications
- Labs Near You
- Lab Details
- Share Test
- Test Shared Success
- Pharmacy Near You
- Pharmacy Details
- Share Prescription
- Prescription Shared Success

Doctor behaviors that must work:
- successful login routes to Doctor Home
- registration progresses Basic → Professional → Practice → Location handling
- Home exposes patient queue and appointments
- Appointments supports filtering and starting consultation
- Patients opens Patient Details
- Patient Details switches Overview/Prescription/Notes
- Prescription supports viewing/managing and sharing to pharmacy
- Notes persist against patient record
- Video Call supports incoming/accepted/ended states
- Reports can be created and shared
- Chats list opens patient conversation and supports messaging
- Block Date supports date + time slot selection + confirmation + success
- blocked slots become unavailable for patient booking when backend supports the contract
- Notifications route to relevant context
- Labs flow supports list → details → test selection/share → success
- Pharmacy flow supports list → details → prescription/share → success

## Delivery Partner coverage
From the supplied Delivery Partner document:
- Splash
- Welcome
- User Type Selection
- Login with OTP
- OTP Verification
- Login with Email
- Profile Setup / Join the Community
- Location Access Permission
- Delivery Dashboard
- Online/Offline availability
- Delivery Request card
- Accept request
- Reject request
- Order Details
- Navigation/Direction
- Cancel Delivery
- Cancellation reason selection
- Other/custom cancellation reason
- Cancellation confirmation/reassignment

Delivery behaviors that must work:
- successful login routes to Delivery Dashboard
- signup + location handling routes to Dashboard
- online/offline controls whether requests are shown/processed according to the backend contract
- accept changes request to accepted state
- reject removes/rejects request
- order details exposes customer/order/prescription context supported by source
- direction opens map/navigation with current location, destination, route and live updates when services are available
- cancel requires a reason
- Other requires custom reason
- confirm cancellation reassigns order according to backend contract
- Keep Delivery returns to the active order flow

## Cross-role requirements
- Role is stored in authenticated session and is never trusted from UI alone.
- A Patient session cannot navigate into Doctor or Delivery Partner protected routes.
- A Doctor session cannot navigate into Patient or Delivery Partner protected routes.
- A Delivery Partner session cannot navigate into Patient or Doctor protected routes.
- Logout clears authentication/session state and returns to shared onboarding.
- Cold launch with an existing valid session must route directly to the correct role Home/Dashboard.
- Expired/invalid session must return to shared authentication.
- Back navigation must never expose another user's protected role stack.
- Loading, success, empty and error states are required for every network-driven screen.
- Offline/network failure behavior must be explicit.
- All critical actions need disabled/loading protection against duplicate submissions.
- All forms need validation and server-error display.

## Important source boundary
The mockup documents define flows and UI requirements. They do not define complete backend API contracts, authentication implementation, database schemas, or third-party provider configuration. Do not invent those details. Inspect the existing Flutter repository/backend contract; otherwise create clearly marked interfaces/placeholders and report the dependency.
