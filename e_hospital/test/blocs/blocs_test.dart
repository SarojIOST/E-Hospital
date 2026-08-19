import 'package:drift/native.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/seed_data.dart';
import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_cubit.dart';
import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_state.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_cubit.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_state.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_state.dart';
import 'package:e_hospital/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:e_hospital/features/chat/presentation/cubit/chat_state.dart';
import 'package:e_hospital/features/pharmacy/presentation/cubit/pharmacy_cubit.dart';
import 'package:e_hospital/features/pharmacy/presentation/cubit/pharmacy_state.dart';
import 'package:e_hospital/shared/data/repositories/repository_impls.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSecureStorageService extends Mock implements SecureStorageService {}

void main() {
  late AppDatabase db;
  late MockSecureStorageService mockSecureStorage;
  late AuthRepositoryImpl authRepo;
  late AppointmentRepositoryImpl aptRepo;
  late PharmacyRepositoryImpl pharmaRepo;
  late AmbulanceRepositoryImpl ambRepo;
  late ChatRepositoryImpl chatRepo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    mockSecureStorage = MockSecureStorageService();
    final seeder = DatabaseSeeder(db);
    await seeder.seedInitialData();

    authRepo = AuthRepositoryImpl(
      userDao: db.userDao,
      secureStorage: mockSecureStorage,
    );

    aptRepo = AppointmentRepositoryImpl(
      appointmentDao: db.appointmentDao,
      userDao: db.userDao,
    );

    pharmaRepo = PharmacyRepositoryImpl(
      pharmacyDao: db.pharmacyDao,
    );

    ambRepo = AmbulanceRepositoryImpl(
      ambulanceDao: db.ambulanceDao,
    );

    chatRepo = ChatRepositoryImpl(
      chatDao: db.chatDao,
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('AuthCubit Tests', () {
    test('loginWithPhone emits Authenticated state', () async {
      when(
        () => mockSecureStorage.saveSession(
          userId: any(named: 'userId'),
          role: any(named: 'role'),
          token: any(named: 'token'),
        ),
      ).thenAnswer(
        (_) async {},
      );

      final cubit = AuthCubit(authRepository: authRepo);
      await cubit.loginWithPhone(AppConstants.seedPatientPhone, '000000');
      expect(cubit.state, isA<Authenticated>());
      await cubit.close();
    });
  });

  group('AppointmentCubit Tests', () {
    test('loadDoctors emits DoctorListLoaded with doctors', () async {
      final cubit = AppointmentCubit(appointmentRepository: aptRepo);
      await cubit.loadDoctors();
      expect(cubit.state, isA<DoctorListLoaded>());
      await cubit.close();
    });
  });

  group('PharmacyCubit Tests', () {
    test('loadMedicines emits MedicinesLoaded', () async {
      final cubit = PharmacyCubit(pharmacyRepository: pharmaRepo);
      await cubit.loadMedicines();
      expect(cubit.state, isA<MedicinesLoaded>());
      await cubit.close();
    });
  });

  group('AmbulanceCubit Tests', () {
    test('requestAmbulance emits AmbulanceRequestedState', () async {
      final cubit = AmbulanceCubit(ambulanceRepository: ambRepo);
      await cubit.requestAmbulance(
        patientId: AppConstants.seedPatientUserId,
        pickupLat: 40.7128,
        pickupLng: -74.0060,
        pickupAddress: 'Main St 101',
      );
      expect(cubit.state, isA<AmbulanceRequestedState>());
      await cubit.close();
    });
  });

  group('ChatCubit Tests', () {
    test('loadChatThreads emits ChatThreadsLoaded', () async {
      final cubit = ChatCubit(chatRepository: chatRepo);
      await cubit.loadChatThreads(AppConstants.seedPatientUserId);
      expect(cubit.state, isA<ChatThreadsLoaded>());
      await cubit.close();
    });
  });
}
