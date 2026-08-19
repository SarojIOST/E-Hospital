import 'package:e_hospital/core/storage/secure_storage_service.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/seed_data.dart';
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

  // 4. Database Seeder
  final seeder = DatabaseSeeder(database);
  await seeder.seedInitialData();
}
