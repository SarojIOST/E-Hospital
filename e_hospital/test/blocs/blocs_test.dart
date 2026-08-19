import 'package:drift/native.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/seed_data.dart';
import 'package:e_hospital/features/ambulance/presentation/bloc/ambulance_bloc.dart';
import 'package:e_hospital/features/appointments/presentation/bloc/appointment_bloc.dart';
import 'package:e_hospital/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:e_hospital/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:e_hospital/features/pharmacy/presentation/bloc/pharmacy_bloc.dart';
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

  group('AuthBloc Tests', () {
    test('login emits AuthLoading then Authenticated', () async {
      when(
        () => mockSecureStorage.saveSession(
          userId: any(named: 'userId'),
          role: any(named: 'role'),
          token: any(named: 'token'),
        ),
      ).thenAnswer(
        (_) async {},
      );

      final bloc = AuthBloc(authRepository: authRepo);
      bloc.add(
        const AuthLoginRequested(
          phone: AppConstants.seedPatientPhone,
          otp: '000000',
        ),
      );

      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AuthLoading>(),
          isA<Authenticated>(),
        ]),
      );
      await bloc.close();
    });
  });

  group('AppointmentBloc Tests', () {
    test('LoadDoctorList emits DoctorListLoaded with doctors', () async {
      final bloc = AppointmentBloc(appointmentRepository: aptRepo);
      bloc.add(const LoadDoctorList());

      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AppointmentLoading>(),
          isA<DoctorListLoaded>(),
        ]),
      );
      await bloc.close();
    });
  });

  group('PharmacyBloc Tests', () {
    test('LoadMedicines emits MedicinesLoaded', () async {
      final bloc = PharmacyBloc(pharmacyRepository: pharmaRepo);
      bloc.add(const LoadMedicines());

      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<PharmacyLoading>(),
          isA<MedicinesLoaded>(),
        ]),
      );
      await bloc.close();
    });
  });

  group('AmbulanceBloc Tests', () {
    test('RequestAmbulanceEvent emits AmbulanceRequestedState', () async {
      final bloc = AmbulanceBloc(ambulanceRepository: ambRepo);
      bloc.add(
        const RequestAmbulanceEvent(
          patientId: AppConstants.seedPatientUserId,
          pickupLat: 40.7128,
          pickupLng: -74.0060,
          pickupAddress: 'Main St 101',
        ),
      );

      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AmbulanceLoading>(),
          isA<AmbulanceRequestedState>(),
        ]),
      );
      await bloc.close();
    });
  });

  group('ChatBloc Tests', () {
    test('LoadChatThreads emits ChatThreadsLoaded', () async {
      final bloc = ChatBloc(chatRepository: chatRepo);
      bloc.add(const LoadChatThreads(AppConstants.seedPatientUserId));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<ChatLoading>(),
          isA<ChatThreadsLoaded>(),
        ]),
      );
      await bloc.close();
    });
  });
}
