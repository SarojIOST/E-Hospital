import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'ambulance_dao.g.dart';

@DriftAccessor(tables: [AmbulanceRequests])
class AmbulanceDao extends DatabaseAccessor<AppDatabase> {
  AmbulanceDao(super.db);

  Future<List<AmbulanceRequest>> getRequestsForPatient(String patientId) =>
      (select(db.ambulanceRequests)
            ..where((a) => a.patientId.equals(patientId)))
          .get();

  Future<int> createRequest(AmbulanceRequestsCompanion request) =>
      into(db.ambulanceRequests).insert(request);

  Future<bool> updateStatus(String id, String status) =>
      (update(db.ambulanceRequests)..where((a) => a.id.equals(id)))
          .write(AmbulanceRequestsCompanion(status: Value(status)))
          .then((rows) => rows > 0);
}
