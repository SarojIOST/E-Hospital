import 'package:drift/native.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/seed_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Database Integration Tests', () {
    test('Seeds initial data properly', () async {
      final seeder = DatabaseSeeder(db);
      await seeder.seedInitialData();

      final patient =
          await db.userDao.getUserById(AppConstants.seedPatientUserId);
      expect(patient, isNotNull);
      expect(patient?.fullName, equals(AppConstants.seedPatientName));

      final doctor =
          await db.userDao.getUserById(AppConstants.seedDoctorUserId);
      expect(doctor, isNotNull);

      final medicines = await db.pharmacyDao.getAllMedicines();
      expect(medicines.length, greaterThanOrEqualTo(3));
    });

    test('User CRUD operations work', () async {
      const userId = 'test_user_1';
      await db.userDao.insertUser(
        UsersCompanion.insert(
          id: userId,
          fullName: 'Test Patient',
          email: 'test@example.com',
          phoneNumber: '+1111111111',
          role: 'Patient',
        ),
      );

      final user = await db.userDao.getUserById(userId);
      expect(user, isNotNull);
      expect(user?.fullName, equals('Test Patient'));
    });
  });
}
