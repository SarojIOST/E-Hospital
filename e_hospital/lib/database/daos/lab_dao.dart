import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'lab_dao.g.dart';

@DriftAccessor(tables: [Labs, LabTests, LabOrders, LabOrderItems, LabReports])
class LabDao extends DatabaseAccessor<AppDatabase> {
  LabDao(super.db);

  Future<List<Lab>> getAllLabs() => select(db.labs).get();

  Future<List<LabTest>> getTestsForLab(String labId) =>
      (select(db.labTests)..where((t) => t.labId.equals(labId))).get();

  Future<List<LabOrder>> getOrdersForPatient(String patientId) =>
      (select(db.labOrders)..where((o) => o.patientId.equals(patientId))).get();

  Future<int> insertLabOrder(LabOrdersCompanion order) =>
      into(db.labOrders).insert(order);

  Future<List<LabReport>> getReportsForOrder(String orderId) =>
      (select(db.labReports)..where((r) => r.labOrderId.equals(orderId))).get();
}
