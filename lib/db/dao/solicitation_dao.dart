import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitations.dart';

import '../app_database.dart';

part 'solicitation_dao.g.dart';

@DriftAccessor(tables: [Solicitations])
class SolicitationDao extends DatabaseAccessor<AppDatabase>
    with _$SolicitationDaoMixin {
  SolicitationDao(AppDatabase db) : super(db);

  //==========================
  // CONSULTAS
  //==========================

  Future<List<Solicitation>> getAll() {
    return (select(
      solicitations,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  }

  Future<Solicitation?> getById(int id) {
    return (select(
      solicitations,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<Solicitation>> getByVendor(int vendedorId) {
    return (select(solicitations)
          ..where((t) => t.vendedorId.equals(vendedorId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<List<Solicitation>> getByStatus(String status) {
    return (select(solicitations)
          ..where((t) => t.status.equals(status))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  //==========================
  // CRUD
  //==========================

  Future<int> insertSolicitation(SolicitationsCompanion solicitation) {
    return into(solicitations).insert(solicitation);
  }

  Future<bool> updateSolicitation(Solicitation solicitation) {
    return update(solicitations).replace(solicitation);
  }

  Future<int> deleteSolicitation(int id) {
    return (delete(solicitations)..where((t) => t.id.equals(id))).go();
  }

  //==========================
  // ATUALIZAÇÕES
  //==========================

  Future<void> updateStatus(int id, String status) async {
    await (update(solicitations)..where((t) => t.id.equals(id))).write(
      SolicitationsCompanion(
        status: Value(status),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateLoadedAmount(int id, double loadedAmount) async {
    await (update(solicitations)..where((t) => t.id.equals(id))).write(
      SolicitationsCompanion(
        loadedAmount: Value(loadedAmount),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> approve(int id, int approvedBy) async {
    await (update(solicitations)..where((t) => t.id.equals(id))).write(
      SolicitationsCompanion(
        status: const Value('approved'),
        approvedBy: Value(approvedBy),
        approvedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> reject(int id, int rejectedBy, String reason) async {
    await (update(solicitations)..where((t) => t.id.equals(id))).write(
      SolicitationsCompanion(
        status: const Value('rejected'),
        rejectedBy: Value(rejectedBy),
        rejectionReason: Value(reason),
        rejectedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> softDelete(int id, int deletedBy) async {
    await (update(solicitations)..where((t) => t.id.equals(id))).write(
      SolicitationsCompanion(
        status: const Value('deleted'),
        deletedBy: Value(deletedBy),
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  //==========================
  // STREAMS
  //==========================

  Stream<List<Solicitation>> watchAll() {
    return (select(
      solicitations,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  }

  Stream<Solicitation?> watchById(int id) {
    return (select(
      solicitations,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Stream<List<Solicitation>> watchByVendor(int vendedorId) {
    return (select(solicitations)
          ..where((t) => t.vendedorId.equals(vendedorId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<List<Solicitation>> watchByStatus(String status) {
    return (select(solicitations)
          ..where((t) => t.status.equals(status))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }
}
