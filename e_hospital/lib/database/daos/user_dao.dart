import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'user_dao.g.dart';

@DriftAccessor(
  tables: [
    Users,
    PatientProfiles,
    DoctorProfiles,
    DeliveryPartnerProfiles,
  ],
)
class UserDao extends DatabaseAccessor<AppDatabase> {
  UserDao(super.db);

  Future<User?> getUserById(String id) =>
      (select(db.users)..where((u) => u.id.equals(id))).getSingleOrNull();

  Future<User?> getUserByPhone(String phone) =>
      (select(db.users)..where((u) => u.phoneNumber.equals(phone)))
          .getSingleOrNull();

  Future<User?> getUserByEmail(String email) =>
      (select(db.users)..where((u) => u.email.equals(email))).getSingleOrNull();

  Future<int> insertUser(UsersCompanion user) => into(db.users).insert(user);

  Future<bool> updateUser(User user) => update(db.users).replace(user);

  Future<PatientProfile?> getPatientProfileByUserId(String userId) =>
      (select(db.patientProfiles)..where((p) => p.userId.equals(userId)))
          .getSingleOrNull();

  Future<DoctorProfile?> getDoctorProfileByUserId(String userId) =>
      (select(db.doctorProfiles)..where((d) => d.userId.equals(userId)))
          .getSingleOrNull();

  Future<DeliveryPartnerProfile?> getDeliveryPartnerProfileByUserId(
    String userId,
  ) =>
      (select(db.deliveryPartnerProfiles)
            ..where((dp) => dp.userId.equals(userId)))
          .getSingleOrNull();

  Future<List<DoctorProfile>> getDoctorsByType(
    String type,
  ) =>
      (select(db.doctorProfiles)
            ..where(
              (d) => d.doctorType.equals(type) & d.isApproved.equals(true),
            ))
          .get();

  Future<List<DoctorProfile>> getAllApprovedDoctors() =>
      (select(db.doctorProfiles)..where((d) => d.isApproved.equals(true)))
          .get();
}
