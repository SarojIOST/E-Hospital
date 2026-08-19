/// The three roles supported by the E-Hospital application.
enum UserRole {
  patient,
  doctor,
  deliveryPartner;

  String get displayName {
    switch (this) {
      case UserRole.patient:
        return 'Patient';
      case UserRole.doctor:
        return 'Doctor';
      case UserRole.deliveryPartner:
        return 'Delivery Partner';
    }
  }

  static UserRole fromString(String value) {
    switch (value) {
      case 'patient':
        return UserRole.patient;
      case 'doctor':
        return UserRole.doctor;
      case 'deliveryPartner':
        return UserRole.deliveryPartner;
      default:
        throw ArgumentError('Unknown UserRole: $value');
    }
  }
}
