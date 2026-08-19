import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:e_hospital/app/config/app_config.dart';
import 'package:e_hospital/database/daos/ambulance_dao.dart';
import 'package:e_hospital/database/daos/appointment_dao.dart';
import 'package:e_hospital/database/daos/chat_dao.dart';
import 'package:e_hospital/database/daos/delivery_dao.dart';
import 'package:e_hospital/database/daos/lab_dao.dart';
import 'package:e_hospital/database/daos/notification_dao.dart';
import 'package:e_hospital/database/daos/pharmacy_dao.dart';
import 'package:e_hospital/database/daos/prescription_dao.dart';
import 'package:e_hospital/database/daos/user_dao.dart';
import 'package:e_hospital/database/tables/tables.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Users,
    PatientProfiles,
    DoctorProfiles,
    DeliveryPartnerProfiles,
    DoctorSchedules,
    DoctorBlockedDates,
    Appointments,
    Prescriptions,
    PrescriptionItems,
    Medicines,
    PharmacyOrders,
    PharmacyOrderItems,
    Deliveries,
    DeliveryStatusLogs,
    Labs,
    LabTests,
    LabOrders,
    LabOrderItems,
    LabReports,
    AmbulanceRequests,
    ChatThreads,
    ChatMessages,
    SubscriptionPlans,
    UserSubscriptions,
    Notifications,
    AuditLogs,
    AppSettings,
  ],
  daos: [
    UserDao,
    AppointmentDao,
    PrescriptionDao,
    PharmacyDao,
    DeliveryDao,
    LabDao,
    AmbulanceDao,
    ChatDao,
    NotificationDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() => LazyDatabase(() async {
        final dbFolder = await getApplicationDocumentsDirectory();
        final file = File(p.join(dbFolder.path, AppConfig.databaseName));
        return NativeDatabase.createInBackground(file);
      });
}
