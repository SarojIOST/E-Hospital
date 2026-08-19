import 'package:drift/drift.dart';
import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/daos/ambulance_dao.dart';
import 'package:e_hospital/database/daos/appointment_dao.dart';
import 'package:e_hospital/database/daos/chat_dao.dart';
import 'package:e_hospital/database/daos/delivery_dao.dart';
import 'package:e_hospital/database/daos/lab_dao.dart';
import 'package:e_hospital/database/daos/notification_dao.dart';
import 'package:e_hospital/database/daos/pharmacy_dao.dart';
import 'package:e_hospital/database/daos/prescription_dao.dart';
import 'package:e_hospital/database/daos/user_dao.dart';
import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/enums/user_role.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

// 1. Auth Repository Impl
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.userDao,
    required this.secureStorage,
  });

  final UserDao userDao;
  final SecureStorageService secureStorage;

  @override
  Future<UserEntity?> getCurrentUser() async {
    final userId = await secureStorage.getUserId();
    if (userId == null) return null;
    final user = await userDao.getUserById(userId);
    if (user == null) return null;
    return _mapUser(user);
  }

  @override
  Future<UserEntity?> loginWithPhone(String phone, String otp) async {
    final user = await userDao.getUserByPhone(phone);
    if (user == null) return null;
    await secureStorage.saveSession(
      userId: user.id,
      role: user.role,
      token: 'token_${user.id}',
    );
    return _mapUser(user);
  }

  @override
  Future<UserEntity?> registerPatient({
    required String fullName,
    required String email,
    required String phone,
  }) async {
    final id = _uuid.v4();
    await userDao.insertUser(
      UsersCompanion.insert(
        id: id,
        fullName: fullName,
        email: email,
        phoneNumber: phone,
        role: UserRole.patient.name,
        isVerified: const Value(true),
      ),
    );
    await secureStorage.saveSession(
      userId: id,
      role: UserRole.patient.name,
      token: 'token_$id',
    );
    return UserEntity(
      id: id,
      fullName: fullName,
      email: email,
      phoneNumber: phone,
      role: UserRole.patient,
      isVerified: true,
    );
  }

  @override
  Future<UserEntity?> registerDoctor({
    required String fullName,
    required String email,
    required String phone,
    required String doctorType,
    required String qualification,
    required int experienceYears,
    required String hospitalName,
    required double consultationFee,
  }) async {
    final userId = _uuid.v4();
    await userDao.insertUser(
      UsersCompanion.insert(
        id: userId,
        fullName: fullName,
        email: email,
        phoneNumber: phone,
        role: UserRole.doctor.name,
        isVerified: const Value(true),
      ),
    );
    final docProfId = _uuid.v4();
    await userDao.db.into(userDao.db.doctorProfiles).insert(
          DoctorProfilesCompanion.insert(
            id: docProfId,
            userId: userId,
            doctorType: doctorType,
            qualification: qualification,
            experienceYears: experienceYears,
            hospitalName: hospitalName,
            consultationFee: consultationFee,
            isApproved: const Value(true),
          ),
        );
    await secureStorage.saveSession(
      userId: userId,
      role: UserRole.doctor.name,
      token: 'token_$userId',
    );
    return UserEntity(
      id: userId,
      fullName: fullName,
      email: email,
      phoneNumber: phone,
      role: UserRole.doctor,
      isVerified: true,
    );
  }

  @override
  Future<UserEntity?> registerDeliveryPartner({
    required String fullName,
    required String email,
    required String phone,
    required String vehicleType,
    required String vehicleNumber,
    required String licenseNumber,
  }) async {
    final userId = _uuid.v4();
    await userDao.insertUser(
      UsersCompanion.insert(
        id: userId,
        fullName: fullName,
        email: email,
        phoneNumber: phone,
        role: UserRole.deliveryPartner.name,
        isVerified: const Value(true),
      ),
    );
    await userDao.db.into(userDao.db.deliveryPartnerProfiles).insert(
          DeliveryPartnerProfilesCompanion.insert(
            id: _uuid.v4(),
            userId: userId,
            vehicleType: vehicleType,
            vehicleNumber: vehicleNumber,
            licenseNumber: licenseNumber,
          ),
        );
    await secureStorage.saveSession(
      userId: userId,
      role: UserRole.deliveryPartner.name,
      token: 'token_$userId',
    );
    return UserEntity(
      id: userId,
      fullName: fullName,
      email: email,
      phoneNumber: phone,
      role: UserRole.deliveryPartner,
      isVerified: true,
    );
  }

  @override
  Future<void> logout() => secureStorage.clearSession();

  UserEntity _mapUser(User u) => UserEntity(
        id: u.id,
        fullName: u.fullName,
        email: u.email,
        phoneNumber: u.phoneNumber,
        role: UserRole.fromString(u.role),
        avatarUrl: u.avatarUrl,
        isVerified: u.isVerified,
      );
}

// 2. Appointment Repository Impl
class AppointmentRepositoryImpl implements AppointmentRepository {
  AppointmentRepositoryImpl({
    required this.appointmentDao,
    required this.userDao,
  });

  final AppointmentDao appointmentDao;
  final UserDao userDao;

  @override
  Future<List<AppointmentEntity>> getAppointmentsForUser(
    String userId,
    String role,
  ) async {
    final list = role == UserRole.patient.name
        ? await appointmentDao.getAppointmentsForPatient(userId)
        : await appointmentDao.getAppointmentsForDoctor(userId);

    return list
        .map(
          (a) => AppointmentEntity(
            id: a.id,
            patientId: a.patientId,
            doctorId: a.doctorId,
            appointmentDate: a.appointmentDate,
            timeSlot: a.timeSlot,
            doctorType: a.doctorType,
            status: a.status,
            consultationFee: a.consultationFee,
            reason: a.reason,
          ),
        )
        .toList();
  }

  @override
  Future<AppointmentEntity> bookAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String timeSlot,
    required String doctorType,
    required double consultationFee,
    String? reason,
  }) async {
    final id = _uuid.v4();
    await appointmentDao.insertAppointment(
      AppointmentsCompanion.insert(
        id: id,
        patientId: patientId,
        doctorId: doctorId,
        appointmentDate: appointmentDate,
        timeSlot: timeSlot,
        doctorType: doctorType,
        status: 'confirmed',
        consultationFee: consultationFee,
        reason: Value(reason),
      ),
    );
    return AppointmentEntity(
      id: id,
      patientId: patientId,
      doctorId: doctorId,
      appointmentDate: appointmentDate,
      timeSlot: timeSlot,
      doctorType: doctorType,
      status: 'confirmed',
      consultationFee: consultationFee,
      reason: reason,
    );
  }

  @override
  Future<bool> updateAppointmentStatus(String appointmentId, String status) =>
      appointmentDao.updateAppointmentStatus(appointmentId, status);

  @override
  Future<List<DoctorProfileEntity>> getDoctorsByType(String doctorType) async {
    final docs = await userDao.getDoctorsByType(doctorType);
    return docs.map(_mapDoctor).toList();
  }

  @override
  Future<List<DoctorProfileEntity>> getAllApprovedDoctors() async {
    final docs = await userDao.getAllApprovedDoctors();
    return docs.map(_mapDoctor).toList();
  }

  DoctorProfileEntity _mapDoctor(DoctorProfile d) => DoctorProfileEntity(
        id: d.id,
        userId: d.userId,
        doctorType: d.doctorType,
        qualification: d.qualification,
        experienceYears: d.experienceYears,
        hospitalName: d.hospitalName,
        consultationFee: d.consultationFee,
        rating: d.rating,
        isApproved: d.isApproved,
        bio: d.bio,
      );
}

// 3. Prescription Repository Impl
class PrescriptionRepositoryImpl implements PrescriptionRepository {
  PrescriptionRepositoryImpl({required this.prescriptionDao});

  final PrescriptionDao prescriptionDao;

  @override
  Future<List<PrescriptionEntity>> getPrescriptionsForPatient(
    String patientId,
  ) async {
    final list = await prescriptionDao.getPrescriptionsForPatient(patientId);
    final results = <PrescriptionEntity>[];
    for (final p in list) {
      final items = await prescriptionDao.getPrescriptionItems(p.id);
      results.add(
        PrescriptionEntity(
          id: p.id,
          appointmentId: p.appointmentId,
          doctorId: p.doctorId,
          patientId: p.patientId,
          diagnosis: p.diagnosis,
          prescriptionDate: p.prescriptionDate,
          items: items
              .map(
                (i) => PrescriptionItemEntity(
                  id: i.id,
                  prescriptionId: i.prescriptionId,
                  medicineName: i.medicineName,
                  dosage: i.dosage,
                  frequency: i.frequency,
                  durationDays: i.durationDays,
                  instructions: i.instructions,
                ),
              )
              .toList(),
          notes: p.notes,
        ),
      );
    }
    return results;
  }

  @override
  Future<List<PrescriptionEntity>> getPrescriptionsForDoctor(
    String doctorId,
  ) async {
    final list = await prescriptionDao.getPrescriptionsForDoctor(doctorId);
    return list
        .map(
          (p) => PrescriptionEntity(
            id: p.id,
            appointmentId: p.appointmentId,
            doctorId: p.doctorId,
            patientId: p.patientId,
            diagnosis: p.diagnosis,
            prescriptionDate: p.prescriptionDate,
            notes: p.notes,
          ),
        )
        .toList();
  }

  @override
  Future<PrescriptionEntity> createPrescription({
    required String appointmentId,
    required String doctorId,
    required String patientId,
    required String diagnosis,
    required List<PrescriptionItemEntity> items,
    String? notes,
  }) async {
    final pId = _uuid.v4();
    await prescriptionDao.insertPrescription(
      PrescriptionsCompanion.insert(
        id: pId,
        appointmentId: appointmentId,
        doctorId: doctorId,
        patientId: patientId,
        diagnosis: diagnosis,
        notes: Value(notes),
      ),
    );
    for (final item in items) {
      await prescriptionDao.insertPrescriptionItem(
        PrescriptionItemsCompanion.insert(
          id: _uuid.v4(),
          prescriptionId: pId,
          medicineName: item.medicineName,
          dosage: item.dosage,
          frequency: item.frequency,
          durationDays: item.durationDays,
          instructions: Value(item.instructions),
        ),
      );
    }
    return PrescriptionEntity(
      id: pId,
      appointmentId: appointmentId,
      doctorId: doctorId,
      patientId: patientId,
      diagnosis: diagnosis,
      prescriptionDate: DateTime.now(),
      items: items,
      notes: notes,
    );
  }
}

// 4. Pharmacy Repository Impl
class PharmacyRepositoryImpl implements PharmacyRepository {
  PharmacyRepositoryImpl({required this.pharmacyDao});

  final PharmacyDao pharmacyDao;

  @override
  Future<List<MedicineEntity>> getAllMedicines() async {
    final list = await pharmacyDao.getAllMedicines();
    return list
        .map(
          (m) => MedicineEntity(
            id: m.id,
            name: m.name,
            category: m.category,
            price: m.price,
            stock: m.stock,
            description: m.description,
            imageUrl: m.imageUrl,
          ),
        )
        .toList();
  }

  @override
  Future<PharmacyOrderEntity> placeOrder({
    required String patientId,
    required String deliveryAddress,
    required List<({String medicineId, int quantity, double price})> items,
  }) async {
    final orderId = _uuid.v4();
    final total = items.fold<double>(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
    await pharmacyDao.insertOrder(
      PharmacyOrdersCompanion.insert(
        id: orderId,
        patientId: patientId,
        totalAmount: total,
        deliveryAddress: deliveryAddress,
        status: 'processing',
      ),
    );
    for (final item in items) {
      await pharmacyDao.insertOrderItem(
        PharmacyOrderItemsCompanion.insert(
          id: _uuid.v4(),
          orderId: orderId,
          medicineId: item.medicineId,
          quantity: item.quantity,
          unitPrice: item.price,
        ),
      );
    }
    return PharmacyOrderEntity(
      id: orderId,
      patientId: patientId,
      totalAmount: total,
      deliveryAddress: deliveryAddress,
      status: 'processing',
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<List<PharmacyOrderEntity>> getOrdersForPatient(
    String patientId,
  ) async {
    final list = await pharmacyDao.getOrdersForPatient(patientId);
    return list
        .map(
          (o) => PharmacyOrderEntity(
            id: o.id,
            patientId: o.patientId,
            totalAmount: o.totalAmount,
            deliveryAddress: o.deliveryAddress,
            status: o.status,
            createdAt: o.createdAt,
            paymentStatus: o.paymentStatus,
          ),
        )
        .toList();
  }
}

// 5. Delivery Repository Impl
class DeliveryRepositoryImpl implements DeliveryRepository {
  DeliveryRepositoryImpl({required this.deliveryDao});

  final DeliveryDao deliveryDao;

  @override
  Future<List<DeliveryEntity>> getDeliveriesForPartner(
    String partnerId,
  ) async {
    final list = await deliveryDao.getDeliveriesForPartner(partnerId);
    return list
        .map(
          (d) => DeliveryEntity(
            id: d.id,
            orderId: d.orderId,
            pickupAddress: d.pickupAddress,
            deliveryAddress: d.deliveryAddress,
            status: d.status,
            deliveryPartnerId: d.deliveryPartnerId,
            assignedAt: d.assignedAt,
            deliveredAt: d.deliveredAt,
          ),
        )
        .toList();
  }

  @override
  Future<bool> updateDeliveryStatus(String deliveryId, String status) =>
      deliveryDao.updateDeliveryStatus(deliveryId, status);
}

// 6. Lab Repository Impl
class LabRepositoryImpl implements LabRepository {
  LabRepositoryImpl({required this.labDao});

  final LabDao labDao;

  @override
  Future<List<LabEntity>> getAllLabs() async {
    final list = await labDao.getAllLabs();
    return list
        .map(
          (l) => LabEntity(
            id: l.id,
            name: l.name,
            address: l.address,
            contactNumber: l.contactNumber,
            rating: l.rating,
            isAvailable: l.isAvailable,
          ),
        )
        .toList();
  }

  @override
  Future<List<LabTestEntity>> getTestsForLab(String labId) async {
    final list = await labDao.getTestsForLab(labId);
    return list
        .map(
          (t) => LabTestEntity(
            id: t.id,
            labId: t.labId,
            testName: t.testName,
            category: t.category,
            price: t.price,
            turnaroundHours: t.turnaroundHours,
            description: t.description,
          ),
        )
        .toList();
  }

  @override
  Future<LabOrderEntity> bookLabTest({
    required String patientId,
    required String labId,
    required List<String> testIds,
    required DateTime bookingDate,
    required double totalAmount,
  }) async {
    final orderId = _uuid.v4();
    await labDao.insertLabOrder(
      LabOrdersCompanion.insert(
        id: orderId,
        patientId: patientId,
        labId: labId,
        status: 'requested',
        bookingDate: bookingDate,
        totalAmount: totalAmount,
      ),
    );
    return LabOrderEntity(
      id: orderId,
      patientId: patientId,
      labId: labId,
      status: 'requested',
      bookingDate: bookingDate,
      totalAmount: totalAmount,
    );
  }

  @override
  Future<List<LabOrderEntity>> getLabOrdersForPatient(
    String patientId,
  ) async {
    final list = await labDao.getOrdersForPatient(patientId);
    return list
        .map(
          (o) => LabOrderEntity(
            id: o.id,
            patientId: o.patientId,
            labId: o.labId,
            status: o.status,
            bookingDate: o.bookingDate,
            totalAmount: o.totalAmount,
          ),
        )
        .toList();
  }
}

// 7. Ambulance Repository Impl
class AmbulanceRepositoryImpl implements AmbulanceRepository {
  AmbulanceRepositoryImpl({required this.ambulanceDao});

  final AmbulanceDao ambulanceDao;

  @override
  Future<AmbulanceRequestEntity> requestAmbulance({
    required String patientId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    String? destinationAddress,
  }) async {
    final id = _uuid.v4();
    await ambulanceDao.createRequest(
      AmbulanceRequestsCompanion.insert(
        id: id,
        patientId: patientId,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        pickupAddress: pickupAddress,
        destinationAddress: Value(destinationAddress),
        status: 'requested',
        assignedDriverName: const Value('Rapid Ambulance #104'),
        driverPhone: const Value('+18009990000'),
      ),
    );
    return AmbulanceRequestEntity(
      id: id,
      patientId: patientId,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      pickupAddress: pickupAddress,
      status: 'requested',
      requestedAt: DateTime.now(),
      destinationAddress: destinationAddress,
      assignedDriverName: 'Rapid Ambulance #104',
      driverPhone: '+18009990000',
    );
  }

  @override
  Future<List<AmbulanceRequestEntity>> getRequestsForPatient(
    String patientId,
  ) async {
    final list = await ambulanceDao.getRequestsForPatient(patientId);
    return list
        .map(
          (a) => AmbulanceRequestEntity(
            id: a.id,
            patientId: a.patientId,
            pickupLat: a.pickupLat,
            pickupLng: a.pickupLng,
            pickupAddress: a.pickupAddress,
            status: a.status,
            requestedAt: a.requestedAt,
            destinationAddress: a.destinationAddress,
            assignedDriverName: a.assignedDriverName,
            driverPhone: a.driverPhone,
          ),
        )
        .toList();
  }

  @override
  Future<bool> cancelRequest(String requestId) =>
      ambulanceDao.updateStatus(requestId, 'cancelled');
}

// 8. Chat Repository Impl
class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl({required this.chatDao});

  final ChatDao chatDao;

  @override
  Future<List<ChatThreadEntity>> getChatThreads(String userId) async {
    final list = await chatDao.getThreadsForUser(userId);
    return list
        .map(
          (t) => ChatThreadEntity(
            id: t.id,
            patientId: t.patientId,
            doctorId: t.doctorId,
            lastMessage: t.lastMessage,
            lastMessageTime: t.lastMessageTime,
            unreadCount: t.unreadCount,
          ),
        )
        .toList();
  }

  @override
  Future<List<ChatMessageEntity>> getMessages(String threadId) async {
    final list = await chatDao.getMessagesForThread(threadId);
    return list
        .map(
          (m) => ChatMessageEntity(
            id: m.id,
            threadId: m.threadId,
            senderId: m.senderId,
            receiverId: m.receiverId,
            messageText: m.messageText,
            timestamp: m.timestamp,
            mediaUrl: m.mediaUrl,
            messageType: m.messageType,
            isRead: m.isRead,
          ),
        )
        .toList();
  }

  @override
  Future<ChatMessageEntity> sendMessage({
    required String threadId,
    required String senderId,
    required String receiverId,
    required String text,
  }) async {
    final id = _uuid.v4();
    await chatDao.sendMessage(
      ChatMessagesCompanion.insert(
        id: id,
        threadId: threadId,
        senderId: senderId,
        receiverId: receiverId,
        messageText: text,
      ),
    );
    return ChatMessageEntity(
      id: id,
      threadId: threadId,
      senderId: senderId,
      receiverId: receiverId,
      messageText: text,
      timestamp: DateTime.now(),
    );
  }
}

// 9. Notification Repository Impl
class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl({required this.notificationDao});

  final NotificationDao notificationDao;

  @override
  Future<List<NotificationEntity>> getNotifications(String userId) async {
    final list = await notificationDao.getNotificationsForUser(userId);
    return list
        .map(
          (n) => NotificationEntity(
            id: n.id,
            userId: n.userId,
            title: n.title,
            body: n.body,
            notificationType: n.notificationType,
            timestamp: n.timestamp,
            isRead: n.isRead,
            payloadJson: n.payloadJson,
          ),
        )
        .toList();
  }

  @override
  Future<bool> markAsRead(String notificationId) =>
      notificationDao.markAsRead(notificationId);
}
