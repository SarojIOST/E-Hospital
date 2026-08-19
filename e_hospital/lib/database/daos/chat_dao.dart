import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'chat_dao.g.dart';

@DriftAccessor(tables: [ChatThreads, ChatMessages])
class ChatDao extends DatabaseAccessor<AppDatabase> {
  ChatDao(super.db);

  Future<List<ChatThread>> getThreadsForUser(String userId) =>
      (select(db.chatThreads)
            ..where(
              (t) => t.patientId.equals(userId) | t.doctorId.equals(userId),
            ))
          .get();

  Future<List<ChatMessage>> getMessagesForThread(String threadId) =>
      (select(db.chatMessages)..where((m) => m.threadId.equals(threadId)))
          .get();

  Future<int> sendMessage(ChatMessagesCompanion message) =>
      into(db.chatMessages).insert(message);
}
