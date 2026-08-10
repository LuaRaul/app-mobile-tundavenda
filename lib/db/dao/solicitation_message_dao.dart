import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitation_messages.dart';

import '../app_database.dart';

part 'solicitation_message_dao.g.dart';

@DriftAccessor(tables: [SolicitationMessages])
class SolicitationMessageDao extends DatabaseAccessor<AppDatabase>
    with _$SolicitationMessageDaoMixin {
  SolicitationMessageDao(AppDatabase db) : super(db);

  Future<List<SolicitationMessage>> getBySolicitation(int solicitationId) {
    return (select(solicitationMessages)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<int> insertMessage(SolicitationMessagesCompanion entity) {
    return into(solicitationMessages).insert(entity);
  }

  Future<bool> updateMessage(SolicitationMessage entity) {
    return update(solicitationMessages).replace(entity);
  }

  Future<int> deleteMessage(int id) {
    return (delete(solicitationMessages)..where((t) => t.id.equals(id))).go();
  }

  Future<void> markAsRead(int id) {
    return (update(solicitationMessages)..where((t) => t.id.equals(id))).write(
      const SolicitationMessagesCompanion(isRead: Value(true)),
    );
  }

  Future<int> unreadCount(int solicitationId) async {
    final query = selectOnly(solicitationMessages)
      ..addColumns([solicitationMessages.id.count()])
      ..where(
        solicitationMessages.solicitationId.equals(solicitationId) &
            solicitationMessages.isRead.equals(false),
      );

    return (await query.getSingle()).read(solicitationMessages.id.count()) ?? 0;
  }
}
