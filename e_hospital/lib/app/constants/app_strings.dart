// ignore_for_file: lines_longer_than_80_chars
/// Centralized application strings file.
/// All user-facing UI text strings MUST be declared here to avoid hardcoded string literals.
/// Organized on a SCREEN-BY-SCREEN basis using dedicated screen header mark comments.
class AppStrings {
  const AppStrings._();

  // ===========================================================================
  // ── General / Common UI Components (Shared Buttons, Dialogs, Errors) ──────
  // ===========================================================================
  static const String appName = 'E-Hospital';
  static const String appTagline = 'Healthcare At Your Fingertips';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String save = 'Save';
  static const String submit = 'Submit';
  static const String confirm = 'Confirm';
  static const String continueText = 'Continue';
  static const String skip = 'Skip';
  static const String skipForNow = 'Skip for now';
  static const String back = 'Back';
  static const String search = 'Search...';
  static const String retry = 'Retry';
  static const String viewAll = 'View All';
  static const String seeDetails = 'See Details';
  static const String close = 'Close';
  static const String loading = 'Loading...';
  static const String noDataFound = 'No Records Found';
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork =
      'Network connection failed. Operating in local mode.';

  // ===========================================================================
  // ── Splash Screen ──────────────────────────────────────────────────────────
  // ===========================================================================
  static const String splashTitle = 'E-Hospital';
  static const String splashSubtitle = 'Healthcare At Your Fingertips';

  // ===========================================================================
  // ── Welcome Screen ─────────────────────────────────────────────────────────
  // ===========================================================================
  static const String welcomeTitle = 'Welcome to E-Hospital';
  static const String welcomeSubtitle =
      'Consult top doctors, order medicine, & book emergency ambulance in seconds.';
  static const String getStarted = 'Get Started';

  // ===========================================================================
  // ── User Type Selection Screen ─────────────────────────────────────────────
  // ===========================================================================
  static const String selectRole = 'Select Your Role';
  static const String selectRoleDescription =
      'Choose how you want to access E-Hospital services';
  static const String rolePatient = 'Patient';
  static const String rolePatientDesc =
      'Book appointments, order medicine, & emergency ambulance';
  static const String roleDoctor = 'Doctor';
  static const String roleDoctorDesc =
      'Manage appointments, write prescriptions, & consult patients';
  static const String roleDeliveryPartner = 'Delivery Partner';
  static const String roleDeliveryPartnerDesc =
      'Deliver medicine orders to patients safely';

  // ===========================================================================
  // ── Patient Login Screen ───────────────────────────────────────────────────
  // ===========================================================================
  static const String patientLoginTitle = 'Patient Sign In';
  static const String patientLoginSubtitle =
      'Enter your mobile number to get started';
  static const String phoneNumberLabel = 'Phone Number';
  static const String sendOtp = 'Send OTP';

  // ===========================================================================
  // ── Doctor Login Screen ────────────────────────────────────────────────────
  // ===========================================================================
  static const String doctorLoginTitle = 'Doctor Sign In';
  static const String doctorLoginSubtitle =
      'Enter your registered doctor mobile number';

  // ===========================================================================
  // ── Delivery Partner Login Screen ──────────────────────────────────────────
  // ===========================================================================
  static const String deliveryLoginTitle = 'Delivery Partner Sign In';
  static const String deliveryLoginSubtitle =
      'Enter your partner mobile number';

  // ===========================================================================
  // ── OTP Verification Screen ────────────────────────────────────────────────
  // ===========================================================================
  static const String otpTitle = 'Verify OTP';
  static const String otpSubtitle = 'Enter the 6-digit code sent to ';
  static const String verifyOtp = 'Verify & Proceed';
  static const String resendOtp = 'Resend OTP';

  // ===========================================================================
  // ── Patient Registration Screen ───────────────────────────────────────────
  // ===========================================================================
  static const String patientRegisterTitle = 'Patient Profile';
  static const String patientRegisterSubtitle =
      'Fill in your details to complete your account';
  static const String fullNameLabel = 'Full Name';
  static const String emailLabel = 'Email Address';
  static const String ageLabel = 'Age';
  static const String genderLabel = 'Gender';
  static const String addressLabel = 'Full Address';
  static const String completeProfile = 'Complete Profile';

  // ===========================================================================
  // ── Doctor Registration Screen ────────────────────────────────────────────
  // ===========================================================================
  static const String doctorRegisterTitle = 'Doctor Registration';
  static const String doctorRegisterSubtitle =
      'Step 1: Personal & Medical Details';
  static const String specializationLabel = 'Medical Specialization';
  static const String licenseNumberLabel = 'Medical License Number';
  static const String experienceYearsLabel = 'Years of Experience';
  static const String submitVerification = 'Submit for Verification';

  // ===========================================================================
  // ── Delivery Partner Registration Screen ──────────────────────────────────
  // ===========================================================================
  static const String deliveryRegisterTitle = 'Delivery Partner Registration';
  static const String deliveryRegisterSubtitle =
      'Provide your vehicle and contact details';
  static const String vehicleNumberLabel = 'Vehicle Registration Number';
  static const String registerPartner = 'Register Partner';

  // ===========================================================================
  // ── Patient Dashboard Screen ───────────────────────────────────────────────
  // ===========================================================================
  static const String patientDashboardTitle = 'E-Hospital Portal';
  static const String patientDashboardGreeting = 'Hello, Patient';
  static const String emergencyAmbulanceBanner = 'Need Emergency Assistance?';
  static const String callAmbulance108 = 'Call 108 Ambulance';
  static const String quickActions = 'Quick Services';
  static const String bookDoctor = 'Book Doctor';
  static const String pharmacyStore = 'Pharmacy Store';
  static const String requestAmbulance = '108 Ambulance';
  static const String doctorConsultations = 'Consultations';

  // ===========================================================================
  // ── Patient Doctor Type / Specialty Screen ────────────────────────────────
  // ===========================================================================
  static const String findDoctorTitle = 'Find Specialized Doctors';
  static const String doctorCategories = 'Specialties';
  static const String doctorCategoriesSubtitle =
      'Select a department to find top doctors';

  // ===========================================================================
  // ── Patient Doctor List Screen ────────────────────────────────────────────
  // ===========================================================================
  static const String availableDoctors = 'Available Doctors';
  static const String searchDoctorsPlaceholder =
      'Search doctors by name or specialty...';
  static const String bookSlot = 'Book Slot';
  static const String experienceYears = 'Years Exp.';
  static const String ratingText = 'Rating';

  // ===========================================================================
  // ── Patient Doctor Profile / Detail Screen ────────────────────────────────
  // ===========================================================================
  static const String doctorProfileTitle = 'Doctor Profile';
  static const String consultationFee = 'Consultation Fee';
  static const String bookAppointment = 'Book Appointment';

  // ===========================================================================
  // ── Patient Appointments Screen ────────────────────────────────────────────
  // ===========================================================================
  static const String myAppointmentsTitle = 'My Appointments';
  static const String noAppointmentsYet =
      'You have no booked appointments yet.';
  static const String cancelAppointment = 'Cancel Appointment';

  // ===========================================================================
  // ── Patient Pharmacy Store Screen ──────────────────────────────────────────
  // ===========================================================================
  static const String pharmacyTitle = 'Online Pharmacy Store';
  static const String searchMedicinesPlaceholder =
      'Search medicines, healthcare products...';
  static const String addToCart = 'Add to Cart';
  static const String buyNow = 'Buy Now';
  static const String orderSummary = 'Order Summary';
  static const String totalAmount = 'Total Amount';
  static const String placeOrder = 'Place Order';
  static const String noMedicinesFound =
      'No medicines available matching your criteria.';

  // ===========================================================================
  // ── Patient 108 Emergency Ambulance Screen ─────────────────────────────────
  // ===========================================================================
  static const String ambulanceTitle = 'Emergency 108 Ambulance';
  static const String requestAmbulanceNow = 'Request Ambulance Now';
  static const String ambulanceDispatched = 'Ambulance Dispatched!';
  static const String driverContact = 'Driver Contact';
  static const String estimatedTime = 'Estimated Arrival';

  // ===========================================================================
  // ── Patient Consultation Chats Screen ──────────────────────────────────────
  // ===========================================================================
  static const String patientChatsTitle = 'Doctor Consultations';
  static const String noChatsYet = 'No active consultation threads.';

  // ===========================================================================
  // ── Patient Chat Detail Screen ─────────────────────────────────────────────
  // ===========================================================================
  static const String typeMessagePlaceholder = 'Type a message...';
  static const String sendMessage = 'Send';

  // ===========================================================================
  // ── Patient Account / Menu Screen ──────────────────────────────────────────
  // ===========================================================================
  static const String patientMenuTitle = 'Patient Account';
  static const String medicalHistory = 'Medical Records';
  static const String logout = 'Log Out';

  // ===========================================================================
  // ── Doctor Dashboard Screen ────────────────────────────────────────────────
  // ===========================================================================
  static const String doctorDashboardTitle = 'Doctor Workspace';
  static const String todayAppointments = "Today's Appointments";
  static const String patientQueue = 'Patient Queue';

  // ===========================================================================
  // ── Doctor Appointments Schedule Screen ────────────────────────────────────
  // ===========================================================================
  static const String doctorAppointmentsTitle = 'Appointment Schedule';
  static const String noDoctorAppointments =
      'No appointments scheduled for today.';

  // ===========================================================================
  // ── Doctor Patient List Screen ─────────────────────────────────────────────
  // ===========================================================================
  static const String doctorPatientsTitle = 'My Patients';
  static const String searchPatientsPlaceholder = 'Search patients...';

  // ===========================================================================
  // ── Doctor Patient Detail Screen ───────────────────────────────────────────
  // ===========================================================================
  static const String patientProfileTitle = 'Patient Profile';
  static const String writePrescription = 'Write Prescription';
  static const String addNotes = 'Add Medical Notes';

  // ===========================================================================
  // ── Doctor Prescription Screen ─────────────────────────────────────────────
  // ===========================================================================
  static const String newPrescriptionTitle = 'New Prescription';
  static const String addMedicineItem = 'Add Medicine Item';
  static const String dosageLabel = 'Dosage';
  static const String instructionsLabel = 'Instructions';
  static const String savePrescription = 'Save & Send to Patient';

  // ===========================================================================
  // ── Doctor Medical Notes Screen ───────────────────────────────────────────
  // ===========================================================================
  static const String medicalNotesTitle = 'Medical Notes';
  static const String enterNotesPlaceholder = 'Enter consultation notes...';
  static const String saveNotes = 'Save Notes';

  // ===========================================================================
  // ── Doctor Block Date / Slot Screen ───────────────────────────────────────
  // ===========================================================================
  static const String blockSlotTitle = 'Block Date / Slot';
  static const String selectBlockDate = 'Select Date';
  static const String confirmBlock = 'Confirm Block Slot';

  // ===========================================================================
  // ── Doctor Notifications Screen ───────────────────────────────────────────
  // ===========================================================================
  static const String doctorNotificationsTitle = 'Doctor Alerts';

  // ===========================================================================
  // ── Doctor Lab Orders Screen ───────────────────────────────────────────────
  // ===========================================================================
  static const String labOrdersTitle = 'Lab Test Orders';

  // ===========================================================================
  // ── Doctor Pharmacy Screen ─────────────────────────────────────────────────
  // ===========================================================================
  static const String doctorPharmacyTitle = 'Pharmacy Inventory';

  // ===========================================================================
  // ── Delivery Partner Dashboard Screen ──────────────────────────────────────
  // ===========================================================================
  static const String deliveryDashboardTitle = 'Delivery Workspace';
  static const String activeDeliveries = 'Active Deliveries';
  static const String onlineStatus = 'You are Online';
  static const String offlineStatus = 'You are Offline';

  // ===========================================================================
  // ── Delivery Order Details Screen ──────────────────────────────────────────
  // ===========================================================================
  static const String deliveryOrderDetailsTitle = 'Delivery Order Detail';
  static const String pickupAddress = 'Pharmacy Pickup Location';
  static const String deliveryAddress = 'Patient Delivery Location';
  static const String acceptDelivery = 'Accept Delivery Order';
  static const String completeDelivery = 'Mark Order Delivered';

  // ===========================================================================
  // ── Delivery Navigation Screen ─────────────────────────────────────────────
  // ===========================================================================
  static const String deliveryNavigationTitle = 'Delivery Route Navigation';
  static const String distanceEtaSimulation = 'Distance & ETA Simulation';

  // ===========================================================================
  // ── Subscription Plans Screen ──────────────────────────────────────────────
  // ===========================================================================
  static const String subscriptionTitle = 'Choose Your Subscription Plan';
  static const String subscriptionSubtitle =
      'Unlock unlimited doctor consultations and priority ambulance booking.';
  static const String monthly = 'Monthly';
  static const String yearly = 'Yearly';
  static const String selectPlan = 'Select Plan';

  // ===========================================================================
  // ── Payment Checkout Screen ────────────────────────────────────────────────
  // ===========================================================================
  static const String paymentTitle = 'Payment Checkout';
  static const String totalPayable = 'Total Payable';
  static const String payNow = 'Pay Now';
  static const String paymentSuccess = 'Payment Completed Successfully!';

  // ===========================================================================
  // ── Telemedicine / Video Call Screen ───────────────────────────────────────
  // ===========================================================================
  static const String videoCallTitle = 'Video Consultation';
  static const String callingDoctor = 'Calling Doctor...';
  static const String videoConnected = 'Connected';
  static const String endCall = 'End Call';

  // ===========================================================================
  // ── Notifications List Screen ──────────────────────────────────────────────
  // ===========================================================================
  static const String notificationsTitle = 'Notifications';
  static const String noNotificationsYet = 'No notifications yet.';
}
