/// Application-wide constants. No magic numbers in feature code.
class AppConstants {
  const AppConstants._();

  // ── Timeouts / Durations ────────────────────────────────────────────────
  static const Duration videoCallRingTimeout = Duration(seconds: 30);
  static const Duration chatSimulationDelay = Duration(seconds: 2);
  static const Duration locationUpdateInterval = Duration(seconds: 5);
  static const Duration ambulanceEtaRefreshInterval = Duration(seconds: 10);

  // ── Pagination ───────────────────────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const int doctorListPageSize = 15;
  static const int chatMessagePageSize = 30;

  // ── Seed data identifiers (deterministic) ────────────────────────────────
  static const String seedPatientUserId = 'seed-patient-001';
  static const String seedPatientName = 'John Doe';
  static const String seedPatientEmail = 'patient@ehospital.com';
  static const String seedPatientPhone = '+911234567890';

  static const String seedDoctorUserId = 'seed-doctor-001';
  static const String seedDoctorName = 'Dr. Sarah Smith';
  static const String seedDoctorEmail = 'doctor@ehospital.com';
  static const String seedDoctorPhone = '+919876543210';

  static const String seedDeliveryUserId = 'seed-delivery-001';
  static const String seedDeliveryName = 'Alex Delivery';
  static const String seedDeliveryEmail = 'delivery@ehospital.com';
  static const String seedDeliveryPhone = '+918765432109';

  static const String seedPatient1Id = 'seed-patient-001';
  static const String seedPatient2Id = 'seed-patient-002';
  static const String seedPatient3Id = 'seed-patient-003';
  static const String seedDoctor1Id = 'seed-doctor-001';
  static const String seedDoctor2Id = 'seed-doctor-002';
  static const String seedDoctor3Id = 'seed-doctor-003';
  static const String seedDoctor4Id = 'seed-doctor-004';
  static const String seedDoctor5Id = 'seed-doctor-005';
  static const String seedDelivery1Id = 'seed-delivery-001';
  static const String seedDelivery2Id = 'seed-delivery-002';

  // ── Demo credentials (development only) ─────────────────────────────────
  static const String demoPatientPhone = '+911234567890';
  static const String demoDoctorPhone = '+919876543210';
  static const String demoDeliveryPhone = '+918765432109';
  static const String demoTestOtp = '000000';
}
