import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitation_responses.dart';

import '../app_database.dart';

part 'solicitation_response_dao.g.dart';

@DriftAccessor(tables: [SolicitationResponses])
class SolicitationResponseDao extends DatabaseAccessor<AppDatabase>
    with _$SolicitationResponseDaoMixin {
  SolicitationResponseDao(AppDatabase db) : super(db);

  //==================================================
  // CONSULTAS
  //==================================================

  Future<List<SolicitationResponse>> getAll() {
    return (select(solicitationResponses)..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ]))
        .get();
  }

  Future<SolicitationResponse?> getById(int id) {
    return (select(
      solicitationResponses,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<SolicitationResponse?> getLastResponse(int solicitationId) {
    return (select(solicitationResponses)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .getSingleOrNull();
  }

  Future<List<SolicitationResponse>> getBySolicitation(int solicitationId) {
    return (select(solicitationResponses)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  //==================================================
  // STREAMS
  //==================================================

  Stream<List<SolicitationResponse>> watchBySolicitation(int solicitationId) {
    return (select(solicitationResponses)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  //==================================================
  // CRUD
  //==================================================

  Future<int> insertResponse(SolicitationResponsesCompanion response) {
    return into(solicitationResponses).insert(response);
  }

  Future<bool> updateResponse(SolicitationResponse response) {
    return update(solicitationResponses).replace(response);
  }

  Future<int> deleteResponse(int id) {
    return (delete(solicitationResponses)..where((t) => t.id.equals(id))).go();
  }

  //==================================================
  // PARTILHA
  //==================================================

  Future<void> markAsShared({
    required int responseId,
    required String channel,
  }) {
    return (update(
      solicitationResponses,
    )..where((t) => t.id.equals(responseId))).write(
      SolicitationResponsesCompanion(
        shared: const Value(true),
        sharedAt: Value(DateTime.now()),
        shareChannel: Value(channel),
      ),
    );
  }
}
