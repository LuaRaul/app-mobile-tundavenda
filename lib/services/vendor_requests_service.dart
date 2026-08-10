import 'package:drift/drift.dart';
import 'package:meu_app/core/di/service_locator.dart';
import 'package:meu_app/core/enums/solicitation_status.dart';

import '../db/app_database.dart';

class VendorRequestsService {
  final AppDatabase _db = locator<AppDatabase>();

  Future<List<SolicitationType>> getAllowedTypes(int vendorId) async {
    final permissions = await (_db.select(
      _db.solicitationPermissions,
    )..where((p) => p.vendedorId.equals(vendorId))).get();

    if (permissions.isEmpty) {
      return [];
    }

    final subtypes = await (_db.select(_db.solicitationSubtypes)).get();

    final allowedTypeIds = subtypes
        .where(
          (s) => permissions.any((p) => p.subtypeId == s.id && p.permitido),
        )
        .map((e) => e.typeId)
        .toSet();

    return (_db.select(
      _db.solicitationTypes,
    )..where((t) => t.id.isIn(allowedTypeIds))).get();
  }

  Future<List<SolicitationSubtype>> getAllowedSubtypes(
    int vendorId,
    int typeId,
  ) async {
    final permissions =
        await (_db.select(_db.solicitationPermissions)..where(
              (p) => p.vendedorId.equals(vendorId) & p.permitido.equals(true),
            ))
            .get();

    final allowedIds = permissions.map((e) => e.subtypeId).toList();

    return (_db.select(
      _db.solicitationSubtypes,
    )..where((s) => s.typeId.equals(typeId) & s.id.isIn(allowedIds))).get();
  }

  Future<int> createRequest({
    required int vendorId,
    required int typeId,
    required int subtypeId,
    required double amount,
    String? observation,
  }) async {
    return await _db
        .into(_db.solicitations)
        .insert(
          SolicitationsCompanion.insert(
            vendedorId: vendorId,
            typeId: typeId,
            subtypeId: subtypeId,
            valor: amount,
            observacao: Value(observation),
            status: Value(SolicitationStatus.pending.value),
            createdAt: Value(DateTime.now()),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<List<Solicitation>> getVendorRequests(int vendorId) {
    return (_db.select(_db.solicitations)
          ..where((s) => s.vendedorId.equals(vendorId))
          ..orderBy([(s) => OrderingTerm.desc(s.createdAt)]))
        .get();
  }

  Future<List<Solicitation>> getVendorRequestsByStatus({
    required int vendorId,
    required SolicitationStatus status,
  }) {
    return (_db.select(_db.solicitations)
          ..where(
            (s) =>
                s.vendedorId.equals(vendorId) & s.status.equals(status.value),
          )
          ..orderBy([(s) => OrderingTerm.desc(s.createdAt)]))
        .get();
  }

  Future<Solicitation?> getRequestDetails(int requestId) async {
    return (_db.select(
      _db.solicitations,
    )..where((s) => s.id.equals(requestId))).getSingleOrNull();
  }

  Future<void> cancelRequest(int requestId) async {
    await (_db.update(
      _db.solicitations,
    )..where((s) => s.id.equals(requestId))).write(
      SolicitationsCompanion(
        status: Value(SolicitationStatus.cancelled.value),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> getPendingCount(int vendorId) async {
    final result =
        await (_db.selectOnly(_db.solicitations)
              ..addColumns([_db.solicitations.id.count()])
              ..where(
                _db.solicitations.vendedorId.equals(vendorId) &
                    _db.solicitations.status.equals(
                      SolicitationStatus.pending.value,
                    ),
              ))
            .getSingle();

    return result.read(_db.solicitations.id.count()) ?? 0;
  }

  Future<int> getApprovedCount(int vendorId) async {
    final result =
        await (_db.selectOnly(_db.solicitations)
              ..addColumns([_db.solicitations.id.count()])
              ..where(
                _db.solicitations.vendedorId.equals(vendorId) &
                    _db.solicitations.status.equals(
                      SolicitationStatus.approved.value,
                    ),
              ))
            .getSingle();

    return result.read(_db.solicitations.id.count()) ?? 0;
  }

  Future<int> getRejectedCount(int vendorId) async {
    final result =
        await (_db.selectOnly(_db.solicitations)
              ..addColumns([_db.solicitations.id.count()])
              ..where(
                _db.solicitations.vendedorId.equals(vendorId) &
                    _db.solicitations.status.equals(
                      SolicitationStatus.rejected.value,
                    ),
              ))
            .getSingle();

    return result.read(_db.solicitations.id.count()) ?? 0;
  }

  Future<double> getTotalRequested(int vendorId) async {
    final requests = await (_db.select(
      _db.solicitations,
    )..where((s) => s.vendedorId.equals(vendorId))).get();

    return requests.fold<double>(0, (sum, item) => sum + item.valor);
  }
}
