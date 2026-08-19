import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'delivery_dao.g.dart';

@DriftAccessor(tables: [Deliveries, DeliveryStatusLogs])
class DeliveryDao extends DatabaseAccessor<AppDatabase> {
  DeliveryDao(super.db);

  Future<List<Delivery>> getDeliveriesForPartner(String partnerId) =>
      (select(db.deliveries)
            ..where((d) => d.deliveryPartnerId.equals(partnerId)))
          .get();

  Future<Delivery?> getDeliveryByOrderId(String orderId) =>
      (select(db.deliveries)..where((d) => d.orderId.equals(orderId)))
          .getSingleOrNull();

  Future<bool> updateDeliveryStatus(String id, String status) =>
      (update(db.deliveries)..where((d) => d.id.equals(id)))
          .write(DeliveriesCompanion(status: Value(status)))
          .then((rows) => rows > 0);

  Future<int> addStatusLog(DeliveryStatusLogsCompanion log) =>
      into(db.deliveryStatusLogs).insert(log);

  Future<List<DeliveryStatusLog>> getStatusLogs(String deliveryId) =>
      (select(db.deliveryStatusLogs)
            ..where((l) => l.deliveryId.equals(deliveryId)))
          .get();
}
