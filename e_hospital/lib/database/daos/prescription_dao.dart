import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'prescription_dao.g.dart';

@DriftAccessor(tables: [Prescriptions, PrescriptionItems])
class PrescriptionDao extends DatabaseAccessor<AppDatabase> {
  PrescriptionDao(super.db);

  Future<List<Prescription>> getPrescriptionsForPatient(String patientId) =>
      (select(db.prescriptions)..where((p) => p.patientId.equals(patientId)))
          .get();

  Future<List<Prescription>> getPrescriptionsForDoctor(String doctorId) =>
      (select(db.prescriptions)..where((p) => p.doctorId.equals(doctorId)))
          .get();

  Future<List<PrescriptionItem>> getPrescriptionItems(String prescriptionId) =>
      (select(db.prescriptionItems)
            ..where((i) => i.prescriptionId.equals(prescriptionId)))
          .get();

  Future<int> insertPrescription(PrescriptionsCompanion prescription) =>
      into(db.prescriptions).insert(prescription);

  Future<int> insertPrescriptionItem(PrescriptionItemsCompanion item) =>
      into(db.prescriptionItems).insert(item);
}
