import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'pharmacy_dao.g.dart';

@DriftAccessor(tables: [Medicines, PharmacyOrders, PharmacyOrderItems])
class PharmacyDao extends DatabaseAccessor<AppDatabase> {
  PharmacyDao(super.db);

  Future<List<Medicine>> getAllMedicines() => select(db.medicines).get();

  Future<Medicine?> getMedicineById(String id) =>
      (select(db.medicines)..where((m) => m.id.equals(id))).getSingleOrNull();

  Future<List<PharmacyOrder>> getOrdersForPatient(String patientId) =>
      (select(db.pharmacyOrders)..where((o) => o.patientId.equals(patientId)))
          .get();

  Future<int> insertOrder(PharmacyOrdersCompanion order) =>
      into(db.pharmacyOrders).insert(order);

  Future<int> insertOrderItem(PharmacyOrderItemsCompanion item) =>
      into(db.pharmacyOrderItems).insert(item);
}
