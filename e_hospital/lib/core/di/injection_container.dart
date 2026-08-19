import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/seed_data.dart';
import 'package:e_hospital/features/ambulance/presentation/bloc/ambulance_bloc.dart';
import 'package:e_hospital/features/appointments/presentation/bloc/appointment_bloc.dart';
import 'package:e_hospital/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:e_hospital/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:e_hospital/features/pharmacy/presentation/bloc/pharmacy_bloc.dart';
import 'package:e_hospital/shared/data/repositories/repository_impls.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencyInjection() async {
  // 1. Core Services
  sl.registerLazySingleton<SecureStorageService>(
    SecureStorageService.new,
  );

  // 2. Database
  final database = AppDatabase();
  sl.registerSingleton<AppDatabase>(database);

  // 3. DAOs
  sl.registerLazySingleton(() => database.userDao);
  sl.registerLazySingleton(() => database.appointmentDao);
  sl.registerLazySingleton(() => database.prescriptionDao);
  sl.registerLazySingleton(() => database.pharmacyDao);
  sl.registerLazySingleton(() => database.deliveryDao);
  sl.registerLazySingleton(() => database.labDao);
  sl.registerLazySingleton(() => database.ambulanceDao);
  sl.registerLazySingleton(() => database.chatDao);
  sl.registerLazySingleton(() => database.notificationDao);

  // 4. Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      userDao: sl(),
      secureStorage: sl(),
    ),
  );

  sl.registerLazySingleton<AppointmentRepository>(
    () => AppointmentRepositoryImpl(
      appointmentDao: sl(),
      userDao: sl(),
    ),
  );

  sl.registerLazySingleton<PrescriptionRepository>(
    () => PrescriptionRepositoryImpl(
      prescriptionDao: sl(),
    ),
  );

  sl.registerLazySingleton<PharmacyRepository>(
    () => PharmacyRepositoryImpl(
      pharmacyDao: sl(),
    ),
  );

  sl.registerLazySingleton<DeliveryRepository>(
    () => DeliveryRepositoryImpl(
      deliveryDao: sl(),
    ),
  );

  sl.registerLazySingleton<LabRepository>(
    () => LabRepositoryImpl(
      labDao: sl(),
    ),
  );

  sl.registerLazySingleton<AmbulanceRepository>(
    () => AmbulanceRepositoryImpl(
      ambulanceDao: sl(),
    ),
  );

  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      chatDao: sl(),
    ),
  );

  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(
      notificationDao: sl(),
    ),
  );

  // 5. BLoCs
  sl.registerFactory(() => AuthBloc(authRepository: sl()));
  sl.registerFactory(() => AppointmentBloc(appointmentRepository: sl()));
  sl.registerFactory(() => PharmacyBloc(pharmacyRepository: sl()));
  sl.registerFactory(() => AmbulanceBloc(ambulanceRepository: sl()));
  sl.registerFactory(() => ChatBloc(chatRepository: sl()));

  // 6. Database Seeder

  final seeder = DatabaseSeeder(database);
  await seeder.seedInitialData();
}
