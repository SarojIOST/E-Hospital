import 'package:drift/native.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/seed_data.dart';
import 'package:e_hospital/shared/data/repositories/repository_impls.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSecureStorageService extends Mock implements SecureStorageService {}

void main() {
  late AppDatabase db;
  late MockSecureStorageService mockSecureStorage;
  late AuthRepositoryImpl authRepository;
  late AppointmentRepositoryImpl appointmentRepository;
  late PharmacyRepositoryImpl pharmacyRepository;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    mockSecureStorage = MockSecureStorageService();
    final seeder = DatabaseSeeder(db);
    await seeder.seedInitialData();

    authRepository = AuthRepositoryImpl(
      userDao: db.userDao,
      secureStorage: mockSecureStorage,
    );

    appointmentRepository = AppointmentRepositoryImpl(
      appointmentDao: db.appointmentDao,
      userDao: db.userDao,
    );

    pharmacyRepository = PharmacyRepositoryImpl(
      pharmacyDao: db.pharmacyDao,
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('Repository Layer Integration Tests', () {
    test('AuthRepository login returns seeded patient', () async {
      when(
        () => mockSecureStorage.saveSession(
          userId: any(named: 'userId'),
          role: any(named: 'role'),
          token: any(named: 'token'),
        ),
      ).thenAnswer(
        (_) async {},
      );

      final user = await authRepository.loginWithPhone(
        AppConstants.seedPatientPhone,
        '000000',
      );

      expect(user, isNotNull);
      expect(user?.fullName, equals(AppConstants.seedPatientName));
    });

    test('AppointmentRepository fetches approved doctors', () async {
      final doctors = await appointmentRepository.getAllApprovedDoctors();
      expect(doctors, isNotEmpty);
      expect(doctors.first.doctorType, equals('General'));
    });

    test('PharmacyRepository fetches medicines catalog', () async {
      final medicines = await pharmacyRepository.getAllMedicines();
      expect(medicines.length, greaterThanOrEqualTo(3));
    });

    test('PharmacyRepository places an order', () async {
      final order = await pharmacyRepository.placeOrder(
        patientId: AppConstants.seedPatientUserId,
        deliveryAddress: '123 Test St',
        items: [(medicineId: 'med_1', quantity: 2, price: 9.99)],
      );

      expect(order.id, isNotEmpty);
      expect(order.totalAmount, equals(19.98));
    });
  });
}
