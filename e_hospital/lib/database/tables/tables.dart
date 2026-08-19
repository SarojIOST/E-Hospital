import 'package:drift/drift.dart';

// 1. Users Table
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get fullName => text()();
  TextColumn get email => text()();
  TextColumn get phoneNumber => text()();
  TextColumn get role => text()(); // Patient, Doctor, DeliveryPartner
  TextColumn get avatarUrl => text().nullable()();
  BoolColumn get isVerified => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// 2. Patient Profiles
class PatientProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  IntColumn get age => integer().nullable()();
  TextColumn get gender => text().nullable()();
  TextColumn get bloodGroup => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get emergencyContact => text().nullable()();
  TextColumn get medicalHistorySummary => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 3. Doctor Profiles
class DoctorProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get doctorType => text()(); // General, Dentist, Cardiology, etc.
  TextColumn get qualification => text()();
  IntColumn get experienceYears => integer()();
  TextColumn get hospitalName => text()();
  RealColumn get consultationFee => real()();
  RealColumn get rating => real().withDefault(const Constant(4.5))();
  BoolColumn get isApproved => boolean().withDefault(const Constant(false))();
  TextColumn get bio => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 4. Delivery Partner Profiles
class DeliveryPartnerProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get vehicleType => text()(); // Bike, Scooter, Car
  TextColumn get vehicleNumber => text()();
  TextColumn get licenseNumber => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  RealColumn get currentLat => real().nullable()();
  RealColumn get currentLng => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 5. Doctor Schedules
class DoctorSchedules extends Table {
  TextColumn get id => text()();
  TextColumn get doctorId => text().references(DoctorProfiles, #id)();
  IntColumn get dayOfWeek => integer()(); // 1=Monday ... 7=Sunday
  TextColumn get startTime => text()(); // HH:mm
  TextColumn get endTime => text()(); // HH:mm
  IntColumn get slotDurationMinutes =>
      integer().withDefault(const Constant(30))();

  @override
  Set<Column> get primaryKey => {id};
}

// 6. Doctor Blocked Dates
class DoctorBlockedDates extends Table {
  TextColumn get id => text()();
  TextColumn get doctorId => text().references(DoctorProfiles, #id)();
  DateTimeColumn get blockedDate => dateTime()();
  TextColumn get reason => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 7. Appointments
class Appointments extends Table {
  TextColumn get id => text()();
  TextColumn get patientId => text().references(Users, #id)();
  TextColumn get doctorId => text().references(DoctorProfiles, #id)();
  DateTimeColumn get appointmentDate => dateTime()();
  TextColumn get timeSlot => text()();
  TextColumn get doctorType => text()();
  TextColumn get status => text()(); // pending, confirmed, completed, cancelled
  TextColumn get reason => text().nullable()();
  RealColumn get consultationFee => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// 8. Prescriptions
class Prescriptions extends Table {
  TextColumn get id => text()();
  TextColumn get appointmentId => text().references(Appointments, #id)();
  TextColumn get doctorId => text().references(DoctorProfiles, #id)();
  TextColumn get patientId => text().references(Users, #id)();
  TextColumn get diagnosis => text()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get prescriptionDate =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// 9. Prescription Items
class PrescriptionItems extends Table {
  TextColumn get id => text()();
  TextColumn get prescriptionId => text().references(Prescriptions, #id)();
  TextColumn get medicineName => text()();
  TextColumn get dosage => text()(); // e.g. 500mg
  TextColumn get frequency => text()(); // e.g. 1-0-1
  IntColumn get durationDays => integer()();
  TextColumn get instructions => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 10. Medicines Catalog
class Medicines extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  RealColumn get price => real()();
  IntColumn get stock => integer()();
  TextColumn get description => text()();
  TextColumn get imageUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 11. Pharmacy Orders
class PharmacyOrders extends Table {
  TextColumn get id => text()();
  TextColumn get patientId => text().references(Users, #id)();
  RealColumn get totalAmount => real()();
  TextColumn get deliveryAddress => text()();
  TextColumn get status =>
      text()(); // pending, processing, out_for_delivery, delivered, cancelled
  TextColumn get paymentStatus => text().withDefault(const Constant('paid'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// 12. Pharmacy Order Items
class PharmacyOrderItems extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().references(PharmacyOrders, #id)();
  TextColumn get medicineId => text().references(Medicines, #id)();
  IntColumn get quantity => integer()();
  RealColumn get unitPrice => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// 13. Deliveries
class Deliveries extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().references(PharmacyOrders, #id)();
  TextColumn get deliveryPartnerId =>
      text().references(DeliveryPartnerProfiles, #id).nullable()();
  TextColumn get pickupAddress => text()();
  TextColumn get deliveryAddress => text()();
  TextColumn get status =>
      text()(); // assigned, picked_up, in_transit, delivered, failed
  DateTimeColumn get assignedAt => dateTime().nullable()();
  DateTimeColumn get deliveredAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 14. Delivery Status Logs
class DeliveryStatusLogs extends Table {
  TextColumn get id => text()();
  TextColumn get deliveryId => text().references(Deliveries, #id)();
  TextColumn get status => text()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  RealColumn get lat => real().nullable()();
  RealColumn get lng => real().nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 15. Diagnostic Labs
class Labs extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get address => text()();
  TextColumn get contactNumber => text()();
  RealColumn get rating => real().withDefault(const Constant(4.5))();
  BoolColumn get isAvailable => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

// 16. Lab Test Catalog
class LabTests extends Table {
  TextColumn get id => text()();
  TextColumn get labId => text().references(Labs, #id)();
  TextColumn get testName => text()();
  TextColumn get category => text()();
  RealColumn get price => real()();
  IntColumn get turnaroundHours => integer()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// 17. Lab Orders
class LabOrders extends Table {
  TextColumn get id => text()();
  TextColumn get patientId => text().references(Users, #id)();
  TextColumn get doctorId =>
      text().references(DoctorProfiles, #id).nullable()();
  TextColumn get labId => text().references(Labs, #id)();
  // Status: requested, scheduled, sample_collected, report_ready, completed
  TextColumn get status => text()();
  DateTimeColumn get bookingDate => dateTime()();
  RealColumn get totalAmount => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// 18. Lab Order Items
class LabOrderItems extends Table {
  TextColumn get id => text()();
  TextColumn get labOrderId => text().references(LabOrders, #id)();
  TextColumn get labTestId => text().references(LabTests, #id)();
  RealColumn get price => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// 19. Lab Reports
class LabReports extends Table {
  TextColumn get id => text()();
  TextColumn get labOrderId => text().references(LabOrders, #id)();
  TextColumn get reportTitle => text()();
  TextColumn get reportFilePath => text()();
  TextColumn get fileType => text().withDefault(const Constant('pdf'))();
  DateTimeColumn get uploadedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// 20. Ambulance Requests
class AmbulanceRequests extends Table {
  TextColumn get id => text()();
  TextColumn get patientId => text().references(Users, #id)();
  RealColumn get pickupLat => real()();
  RealColumn get pickupLng => real()();
  TextColumn get pickupAddress => text()();
  TextColumn get destinationAddress => text().nullable()();
  TextColumn get status =>
      text()(); // requested, dispatched, arrived, completed, cancelled
  DateTimeColumn get requestedAt =>
      dateTime().withDefault(currentDateAndTime)();
  TextColumn get assignedDriverName => text().nullable()();
  TextColumn get driverPhone => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 21. Chat Threads
class ChatThreads extends Table {
  TextColumn get id => text()();
  TextColumn get patientId => text().references(Users, #id)();
  TextColumn get doctorId => text().references(DoctorProfiles, #id)();
  TextColumn get lastMessage => text().nullable()();
  DateTimeColumn get lastMessageTime => dateTime().nullable()();
  IntColumn get unreadCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

// 22. Chat Messages
class ChatMessages extends Table {
  TextColumn get id => text()();
  TextColumn get threadId => text().references(ChatThreads, #id)();
  TextColumn get senderId => text().references(Users, #id)();
  TextColumn get receiverId => text().references(Users, #id)();
  TextColumn get messageText => text()();
  TextColumn get mediaUrl => text().nullable()();
  TextColumn get messageType => text().withDefault(const Constant('text'))();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

// 23. Subscription Plans
class SubscriptionPlans extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  RealColumn get price => real()();
  IntColumn get durationMonths => integer()();
  TextColumn get featuresJson => text()();
  BoolColumn get isPopular => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

// 24. User Subscriptions
class UserSubscriptions extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get planId => text().references(SubscriptionPlans, #id)();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

// 25. Notifications
class Notifications extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get notificationType => text()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  TextColumn get payloadJson => text().nullable()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// 26. Audit Logs
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().nullable()();
  TextColumn get action => text()();
  TextColumn get target => text()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  TextColumn get details => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 27. App Settings
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
