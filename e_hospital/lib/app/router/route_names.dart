/// All named routes for the E-Hospital application.
class RouteNames {
  const RouteNames._();

  // ── Shared Auth ──────────────────────────────────────────────────────────
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String userTypeSelection = '/select-role';
  static const String patientLogin = '/patient/login';
  static const String doctorLogin = '/doctor/login';
  static const String deliveryLogin = '/delivery/login';
  static const String otpVerification = '/otp';
  static const String patientRegistration = '/patient/register';
  static const String doctorRegistration = '/doctor/register';
  static const String deliveryRegistration = '/delivery/register';

  // ── Patient ──────────────────────────────────────────────────────────────
  static const String patientDashboard = '/patient/dashboard';
  static const String patientAmbulance = '/patient/ambulance';
  static const String patientAmbulanceTracking = '/patient/ambulance/tracking';
  static const String patientLocationSelect = '/patient/location';
  static const String patientDoctorType = '/patient/doctor-type';
  static const String patientDoctorList = '/patient/doctors';
  static const String patientDoctorProfile = '/patient/doctors/:doctorId';
  static const String patientDoctorDetail = '/patient/doctors/:doctorId/detail';
  static const String patientConsultationRequest =
      '/patient/consultation-request';
  static const String patientVideoCall = '/patient/video-call';
  static const String patientChats = '/patient/chats';
  static const String patientChatDetail = '/patient/chats/:conversationId';
  static const String patientScheduleAppointment = '/patient/schedule';
  static const String patientAppointmentConfirm =
      '/patient/appointment/confirm';
  static const String patientAppointmentSuccess =
      '/patient/appointment/success';
  static const String patientAppointments = '/patient/appointments';
  static const String patientNotifications = '/patient/notifications';
  static const String patientPharmacy = '/patient/pharmacy';
  static const String patientPharmacyDetail = '/patient/pharmacy/:pharmacyId';
  static const String patientDeliveryTracking = '/patient/delivery/:orderId';
  static const String patientMenu = '/patient/menu';
  static const String patientProfile = '/patient/profile';

  // ── Doctor ───────────────────────────────────────────────────────────────
  static const String doctorDashboard = '/doctor/dashboard';
  static const String doctorVerificationPending = '/doctor/pending';
  static const String doctorAppointments = '/doctor/appointments';
  static const String doctorPatients = '/doctor/patients';
  static const String doctorPatientDetail = '/doctor/patients/:patientId';
  static const String doctorPrescription = '/doctor/prescription';
  static const String doctorNotes = '/doctor/notes';
  static const String doctorReports = '/doctor/reports';
  static const String doctorVideoCall = '/doctor/video-call';
  static const String doctorChats = '/doctor/chats';
  static const String doctorChatDetail = '/doctor/chats/:conversationId';
  static const String doctorBlockDate = '/doctor/block-date';
  static const String doctorLabs = '/doctor/labs';
  static const String doctorPharmacy = '/doctor/pharmacy';
  static const String doctorNotifications = '/doctor/notifications';

  // ── Delivery Partner ─────────────────────────────────────────────────────
  static const String deliveryDashboard = '/delivery/dashboard';
  static const String deliveryOrderDetail = '/delivery/orders/:orderId';
  static const String deliveryNavigation = '/delivery/navigate/:orderId';
  static const String deliveryCancellation = '/delivery/cancel/:orderId';
  static const String deliveryNotifications = '/delivery/notifications';

  // ── Subscription ─────────────────────────────────────────────────────────
  static const String subscriptionPlans = '/subscription/plans';
  static const String subscriptionPayment = '/subscription/payment';
  static const String subscriptionSuccess = '/subscription/success';
  static const String subscriptionFailure = '/subscription/failure';
  static const String subscriptionRestore = '/subscription/restore';
}
