import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/daos/user_dao.dart';
import 'package:e_hospital/database/seed_data.dart';
import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_cubit.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_cubit.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_hospital/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:e_hospital/features/pharmacy/presentation/cubit/pharmacy_cubit.dart';
import 'package:e_hospital/shared/data/repositories/repository_impls.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencyInjection() async {
  // 1. Core Services
  if (!sl.isRegistered<SecureStorageService>()) {
    sl.registerLazySingleton<SecureStorageService>(
      SecureStorageService.new,
    );
  }

  // 2. Database
  if (!sl.isRegistered<AppDatabase>()) {
    final database = AppDatabase();
    sl.registerSingleton<AppDatabase>(database);
  }
  final database = sl<AppDatabase>();

  // 3. DAOs
  if (!sl.isRegistered<UserDao>()) {
    sl.registerLazySingleton(() => database.userDao);
    sl.registerLazySingleton(() => database.appointmentDao);
    sl.registerLazySingleton(() => database.prescriptionDao);
    sl.registerLazySingleton(() => database.pharmacyDao);
    sl.registerLazySingleton(() => database.deliveryDao);
    sl.registerLazySingleton(() => database.labDao);
    sl.registerLazySingleton(() => database.ambulanceDao);
    sl.registerLazySingleton(() => database.chatDao);
    sl.registerLazySingleton(() => database.notificationDao);
  }

  // 4. Repositories
  if (!sl.isRegistered<AuthRepository>()) {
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
  }

  // 5. Cubits
  if (!sl.isRegistered<AuthCubit>()) {
    sl.registerFactory(() => AuthCubit(authRepository: sl()));
    sl.registerFactory(() => AppointmentCubit(appointmentRepository: sl()));
    sl.registerFactory(() => PharmacyCubit(pharmacyRepository: sl()));
    sl.registerFactory(() => AmbulanceCubit(ambulanceRepository: sl()));
    sl.registerFactory(() => ChatCubit(chatRepository: sl()));
  }

  // 6. Database Seeder
  final seeder = DatabaseSeeder(database);
  await seeder.seedInitialData();
}
