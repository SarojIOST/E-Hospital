import 'package:e_hospital/shared/domain/entities/entities.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCurrentUser();
  Future<UserEntity?> loginWithPhone(String phone, String otp);
  Future<UserEntity?> registerPatient({
    required String fullName,
    required String email,
    required String phone,
  });
  Future<UserEntity?> registerDoctor({
    required String fullName,
    required String email,
    required String phone,
    required String doctorType,
    required String qualification,
    required int experienceYears,
    required String hospitalName,
    required double consultationFee,
  });
  Future<UserEntity?> registerDeliveryPartner({
    required String fullName,
    required String email,
    required String phone,
    required String vehicleType,
    required String vehicleNumber,
    required String licenseNumber,
  });
  Future<void> logout();
}

abstract class AppointmentRepository {
  Future<List<AppointmentEntity>> getAppointmentsForUser(
    String userId,
    String role,
  );
  Future<AppointmentEntity> bookAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String timeSlot,
    required String doctorType,
    required double consultationFee,
    String? reason,
  });
  Future<bool> updateAppointmentStatus(String appointmentId, String status);
  Future<List<DoctorProfileEntity>> getDoctorsByType(String doctorType);
  Future<List<DoctorProfileEntity>> getAllApprovedDoctors();
}

abstract class PrescriptionRepository {
  Future<List<PrescriptionEntity>> getPrescriptionsForPatient(String patientId);
  Future<List<PrescriptionEntity>> getPrescriptionsForDoctor(String doctorId);
  Future<PrescriptionEntity> createPrescription({
    required String appointmentId,
    required String doctorId,
    required String patientId,
    required String diagnosis,
    required List<PrescriptionItemEntity> items,
    String? notes,
  });
}

abstract class PharmacyRepository {
  Future<List<MedicineEntity>> getAllMedicines();
  Future<PharmacyOrderEntity> placeOrder({
    required String patientId,
    required String deliveryAddress,
    required List<({String medicineId, int quantity, double price})> items,
  });
  Future<List<PharmacyOrderEntity>> getOrdersForPatient(String patientId);
}

abstract class DeliveryRepository {
  Future<List<DeliveryEntity>> getDeliveriesForPartner(String partnerId);
  Future<bool> updateDeliveryStatus(String deliveryId, String status);
}

abstract class LabRepository {
  Future<List<LabEntity>> getAllLabs();
  Future<List<LabTestEntity>> getTestsForLab(String labId);
  Future<LabOrderEntity> bookLabTest({
    required String patientId,
    required String labId,
    required List<String> testIds,
    required DateTime bookingDate,
    required double totalAmount,
  });
  Future<List<LabOrderEntity>> getLabOrdersForPatient(String patientId);
}

abstract class AmbulanceRepository {
  Future<AmbulanceRequestEntity> requestAmbulance({
    required String patientId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    String? destinationAddress,
  });
  Future<List<AmbulanceRequestEntity>> getRequestsForPatient(String patientId);
  Future<bool> cancelRequest(String requestId);
}

abstract class ChatRepository {
  Future<List<ChatThreadEntity>> getChatThreads(String userId);
  Future<List<ChatMessageEntity>> getMessages(String threadId);
  Future<ChatMessageEntity> sendMessage({
    required String threadId,
    required String senderId,
    required String receiverId,
    required String text,
  });
}

abstract class NotificationRepository {
  Future<List<NotificationEntity>> getNotifications(String userId);
  Future<bool> markAsRead(String notificationId);
}
