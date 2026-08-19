import 'package:e_hospital/shared/domain/enums/user_role.dart';

class UserEntity {
  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.role,
    this.avatarUrl,
    this.isVerified = false,
  });

  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final UserRole role;
  final String? avatarUrl;
  final bool isVerified;
}

class PatientProfileEntity {
  const PatientProfileEntity({
    required this.id,
    required this.userId,
    this.age,
    this.gender,
    this.bloodGroup,
    this.address,
    this.emergencyContact,
    this.medicalHistorySummary,
  });

  final String id;
  final String userId;
  final int? age;
  final String? gender;
  final String? bloodGroup;
  final String? address;
  final String? emergencyContact;
  final String? medicalHistorySummary;
}

class DoctorProfileEntity {
  const DoctorProfileEntity({
    required this.id,
    required this.userId,
    required this.doctorType,
    required this.qualification,
    required this.experienceYears,
    required this.hospitalName,
    required this.consultationFee,
    this.rating = 4.5,
    this.isApproved = false,
    this.bio,
    this.doctorName,
    this.avatarUrl,
  });

  final String id;
  final String userId;
  final String doctorType;
  final String qualification;
  final int experienceYears;
  final String hospitalName;
  final double consultationFee;
  final double rating;
  final bool isApproved;
  final String? bio;
  final String? doctorName;
  final String? avatarUrl;
}

class DeliveryPartnerProfileEntity {
  const DeliveryPartnerProfileEntity({
    required this.id,
    required this.userId,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.licenseNumber,
    this.isActive = true,
    this.currentLat,
    this.currentLng,
  });

  final String id;
  final String userId;
  final String vehicleType;
  final String vehicleNumber;
  final String licenseNumber;
  final bool isActive;
  final double? currentLat;
  final double? currentLng;
}

class AppointmentEntity {
  const AppointmentEntity({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.appointmentDate,
    required this.timeSlot,
    required this.doctorType,
    required this.status,
    required this.consultationFee,
    this.reason,
    this.doctorName,
    this.patientName,
  });

  final String id;
  final String patientId;
  final String doctorId;
  final DateTime appointmentDate;
  final String timeSlot;
  final String doctorType;
  final String status;
  final double consultationFee;
  final String? reason;
  final String? doctorName;
  final String? patientName;
}

class PrescriptionEntity {
  const PrescriptionEntity({
    required this.id,
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    required this.diagnosis,
    required this.prescriptionDate,
    this.items = const [],
    this.notes,
    this.doctorName,
  });

  final String id;
  final String appointmentId;
  final String doctorId;
  final String patientId;
  final String diagnosis;
  final DateTime prescriptionDate;
  final String? notes;
  final List<PrescriptionItemEntity> items;
  final String? doctorName;
}

class PrescriptionItemEntity {
  const PrescriptionItemEntity({
    required this.id,
    required this.prescriptionId,
    required this.medicineName,
    required this.dosage,
    required this.frequency,
    required this.durationDays,
    this.instructions,
  });

  final String id;
  final String prescriptionId;
  final String medicineName;
  final String dosage;
  final String frequency;
  final int durationDays;
  final String? instructions;
}

class MedicineEntity {
  const MedicineEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.description,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final int stock;
  final String description;
  final String? imageUrl;
}

class PharmacyOrderEntity {
  const PharmacyOrderEntity({
    required this.id,
    required this.patientId,
    required this.totalAmount,
    required this.deliveryAddress,
    required this.status,
    required this.createdAt,
    this.paymentStatus = 'paid',
  });

  final String id;
  final String patientId;
  final double totalAmount;
  final String deliveryAddress;
  final String status;
  final DateTime createdAt;
  final String paymentStatus;
}

class DeliveryEntity {
  const DeliveryEntity({
    required this.id,
    required this.orderId,
    required this.pickupAddress,
    required this.deliveryAddress,
    required this.status,
    this.deliveryPartnerId,
    this.assignedAt,
    this.deliveredAt,
  });

  final String id;
  final String orderId;
  final String pickupAddress;
  final String deliveryAddress;
  final String status;
  final String? deliveryPartnerId;
  final DateTime? assignedAt;
  final DateTime? deliveredAt;
}

class LabEntity {
  const LabEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.contactNumber,
    this.rating = 4.5,
    this.isAvailable = true,
  });

  final String id;
  final String name;
  final String address;
  final String contactNumber;
  final double rating;
  final bool isAvailable;
}

class LabTestEntity {
  const LabTestEntity({
    required this.id,
    required this.labId,
    required this.testName,
    required this.category,
    required this.price,
    required this.turnaroundHours,
    required this.description,
  });

  final String id;
  final String labId;
  final String testName;
  final String category;
  final double price;
  final int turnaroundHours;
  final String description;
}

class LabOrderEntity {
  const LabOrderEntity({
    required this.id,
    required this.patientId,
    required this.labId,
    required this.status,
    required this.bookingDate,
    required this.totalAmount,
    this.doctorId,
    this.labName,
  });

  final String id;
  final String patientId;
  final String labId;
  final String status;
  final DateTime bookingDate;
  final double totalAmount;
  final String? doctorId;
  final String? labName;
}

class AmbulanceRequestEntity {
  const AmbulanceRequestEntity({
    required this.id,
    required this.patientId,
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupAddress,
    required this.status,
    required this.requestedAt,
    this.destinationAddress,
    this.assignedDriverName,
    this.driverPhone,
  });

  final String id;
  final String patientId;
  final double pickupLat;
  final double pickupLng;
  final String pickupAddress;
  final String status;
  final DateTime requestedAt;
  final String? destinationAddress;
  final String? assignedDriverName;
  final String? driverPhone;
}

class ChatThreadEntity {
  const ChatThreadEntity({
    required this.id,
    required this.patientId,
    required this.doctorId,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.doctorName,
    this.patientName,
  });

  final String id;
  final String patientId;
  final String doctorId;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final String? doctorName;
  final String? patientName;
}

class ChatMessageEntity {
  const ChatMessageEntity({
    required this.id,
    required this.threadId,
    required this.senderId,
    required this.receiverId,
    required this.messageText,
    required this.timestamp,
    this.mediaUrl,
    this.messageType = 'text',
    this.isRead = false,
  });

  final String id;
  final String threadId;
  final String senderId;
  final String receiverId;
  final String messageText;
  final DateTime timestamp;
  final String? mediaUrl;
  final String messageType;
  final bool isRead;
}

class NotificationEntity {
  const NotificationEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.notificationType,
    required this.timestamp,
    this.isRead = false,
    this.payloadJson,
  });

  final String id;
  final String userId;
  final String title;
  final String body;
  final String notificationType;
  final DateTime timestamp;
  final bool isRead;
  final String? payloadJson;
}
