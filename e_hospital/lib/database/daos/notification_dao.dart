import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'notification_dao.g.dart';

@DriftAccessor(tables: [Notifications])
class NotificationDao extends DatabaseAccessor<AppDatabase> {
  NotificationDao(super.db);

  Future<List<Notification>> getNotificationsForUser(String userId) =>
      (select(db.notifications)..where((n) => n.userId.equals(userId))).get();

  Future<int> addNotification(NotificationsCompanion notification) =>
      into(db.notifications).insert(notification);

  Future<bool> markAsRead(String notificationId) =>
      (update(db.notifications)..where((n) => n.id.equals(notificationId)))
          .write(const NotificationsCompanion(isRead: Value(true)))
          .then((rows) => rows > 0);
}
