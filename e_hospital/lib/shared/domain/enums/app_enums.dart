/// Appointment booking status.
enum AppointmentStatus {
  pending,
  confirmed,
  inProgress,
  completed,
  cancelled,
  noShow;
}

/// Consultation type.
enum ConsultationType { video, inPerson, chat }

/// Prescription status.
enum PrescriptionStatus { active, completed, shared, cancelled }

/// Order / delivery status.
enum OrderStatus {
  pending,
  accepted,
  pickedUp,
  inTransit,
  delivered,
  cancelled,
  reassigned;
}

/// Ambulance request status.
enum AmbulanceStatus {
  requested,
  dispatched,
  onTheWay,
  arrived,
  completed,
  cancelled;
}

/// Notification type.
enum NotificationType {
  consultation,
  appointment,
  appointmentAccepted,
  chat,
  deliveryUpdate,
  ambulanceUpdate,
  system;
}

/// Doctor verification status.
enum DoctorVerificationStatus { pending, verified, rejected, suspended }

/// Delivery partner availability.
enum DeliveryAvailability { online, offline }

/// Subscription billing period.
enum BillingPeriod { monthly, yearly }

/// Subscription / payment status.
enum SubscriptionStatus { active, expired, cancelled, pending }

enum PaymentStatus { processing, success, failed, cancelled, pending, restored }

/// Video call state.
enum VideoCallState {
  idle,
  calling,
  ringing,
  connecting,
  connected,
  reconnecting,
  ended,
  failed;
}
