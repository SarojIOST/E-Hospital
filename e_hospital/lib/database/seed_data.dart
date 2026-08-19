import 'package:drift/drift.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/shared/domain/enums/user_role.dart';

class DatabaseSeeder {
  const DatabaseSeeder(this.db);

  final AppDatabase db;

  Future<void> seedInitialData() async {
    final existingUsers =
        await db.userDao.getUserById(AppConstants.seedPatientUserId);
    if (existingUsers != null) return; // Already seeded

    // 1. Seed Demo Patient
    await db.userDao.insertUser(
      UsersCompanion.insert(
        id: AppConstants.seedPatientUserId,
        fullName: AppConstants.seedPatientName,
        email: AppConstants.seedPatientEmail,
        phoneNumber: AppConstants.seedPatientPhone,
        role: UserRole.patient.name,
        isVerified: const Value(true),
      ),
    );

    await db.into(db.patientProfiles).insert(
          PatientProfilesCompanion.insert(
            id: 'patient_profile_1',
            userId: AppConstants.seedPatientUserId,
            age: const Value(28),
            gender: const Value('Male'),
            bloodGroup: const Value('O+'),
            address: const Value('123 Health Ave, Metro City'),
            emergencyContact: const Value('+19998887777'),
          ),
        );

    // 2. Seed Demo Doctor
    await db.userDao.insertUser(
      UsersCompanion.insert(
        id: AppConstants.seedDoctorUserId,
        fullName: AppConstants.seedDoctorName,
        email: AppConstants.seedDoctorEmail,
        phoneNumber: AppConstants.seedDoctorPhone,
        role: UserRole.doctor.name,
        isVerified: const Value(true),
      ),
    );

    await db.into(db.doctorProfiles).insert(
          DoctorProfilesCompanion.insert(
            id: 'doc_prof_1',
            userId: AppConstants.seedDoctorUserId,
            doctorType: 'General',
            qualification: 'MD, MBBS',
            experienceYears: 12,
            hospitalName: 'Metro General Hospital',
            consultationFee: 50.0,
            isApproved: const Value(true),
          ),
        );

    // 3. Seed Demo Delivery Partner
    await db.userDao.insertUser(
      UsersCompanion.insert(
        id: AppConstants.seedDeliveryUserId,
        fullName: AppConstants.seedDeliveryName,
        email: AppConstants.seedDeliveryEmail,
        phoneNumber: AppConstants.seedDeliveryPhone,
        role: UserRole.deliveryPartner.name,
        isVerified: const Value(true),
      ),
    );

    await db.into(db.deliveryPartnerProfiles).insert(
          DeliveryPartnerProfilesCompanion.insert(
            id: 'del_prof_1',
            userId: AppConstants.seedDeliveryUserId,
            vehicleType: 'Bike',
            vehicleNumber: 'NY-1234',
            licenseNumber: 'DL-99887766',
            isActive: const Value(true),
          ),
        );

    // 4. Seed Medicines Catalog
    final medicinesList = [
      MedicinesCompanion.insert(
        id: 'med_1',
        name: 'Paracetamol 500mg',
        category: 'Pain Relief',
        price: 9.99,
        stock: 100,
        description: 'Effective fever and pain reliever tablet.',
      ),
      MedicinesCompanion.insert(
        id: 'med_2',
        name: 'Amoxicillin 250mg',
        category: 'Antibiotics',
        price: 14.50,
        stock: 50,
        description: 'Broad-spectrum antibiotic capsule.',
      ),
      MedicinesCompanion.insert(
        id: 'med_3',
        name: 'Vitamin C 1000mg',
        category: 'Supplements',
        price: 19.99,
        stock: 200,
        description: 'Immunity booster effervescent tablets.',
      ),
    ];
    for (final m in medicinesList) {
      await db.into(db.medicines).insert(m);
    }

    // 5. Seed Labs Catalog
    await db.into(db.labs).insert(
          LabsCompanion.insert(
            id: 'lab_1',
            name: 'Metro Diagnostics',
            address: '456 Lab Street, Metro City',
            contactNumber: '+18005551234',
            rating: const Value(4.8),
          ),
        );

    await db.into(db.labTests).insert(
          LabTestsCompanion.insert(
            id: 'test_1',
            labId: 'lab_1',
            testName: 'Complete Blood Count (CBC)',
            category: 'Hematology',
            price: 29.99,
            turnaroundHours: 24,
            description: 'Comprehensive analysis of blood cell counts.',
          ),
        );
  }
}
