import 'package:meu_app/core/enums/solicitation_status.dart';

import '../db/app_database.dart';
import 'package:drift/drift.dart';

class AdminRequestStats {
  final int pendentes;
  final int aprovadas;
  final int rejeitadas;
  final int hoje;

  AdminRequestStats({
    required this.pendentes,
    required this.aprovadas,
    required this.rejeitadas,
    required this.hoje,
  });
}

class AdminRequestListItem {
  final int id;
  final String vendedorNome;
  final String tipo;
  final String subtipo;
  final String status;

  final double valor;

  final double valorCarregado;

  final DateTime createdAt;

  const AdminRequestListItem({
    required this.id,
    required this.vendedorNome,
    required this.tipo,
    required this.subtipo,
    required this.status,
    required this.valor,
    required this.valorCarregado,
    required this.createdAt,
  });
}

class AdminRequestsService {
  final AppDatabase _db;
  AdminRequestsService(this._db);
  // ===========================
  // DASHBOARD
  // ===========================

  Future<AdminRequestStats> getDashboardStats() async {
    final today = DateTime.now();

    final pendentes = await (_db.select(
      _db.solicitations,
    )..where((t) => t.status.equals(SolicitationStatus.pending.value))).get();

    final aprovadas = await (_db.select(
      _db.solicitations,
    )..where((t) => t.status.equals(SolicitationStatus.approved.value))).get();

    final rejeitadas = await (_db.select(
      _db.solicitations,
    )..where((t) => t.status.equals(SolicitationStatus.rejected.value))).get();

    final hoje =
        await (_db.select(_db.solicitations)..where(
              (t) =>
                  t.createdAt.year.equals(today.year) &
                  t.createdAt.month.equals(today.month) &
                  t.createdAt.day.equals(today.day),
            ))
            .get();

    return AdminRequestStats(
      pendentes: pendentes.length,
      aprovadas: aprovadas.length,
      rejeitadas: rejeitadas.length,
      hoje: hoje.length,
    );
  }

  // ===========================
  // LISTAGEM
  // ===========================

  Future<List<AdminRequestListItem>> getRequests({
    SolicitationStatus? status,
    int? vendedorId,
    int? typeId,
  }) async {
    final query = _db.select(_db.solicitations);

    if (status != null) {
      query.where((t) => t.status.equals(status.value));
    }

    if (vendedorId != null) {
      query.where((t) => t.vendedorId.equals(vendedorId));
    }

    if (typeId != null) {
      query.where((t) => t.typeId.equals(typeId));
    }

    final solicitations = await query.get();

    final result = <AdminRequestListItem>[];

    for (final item in solicitations) {
      final vendedor = await (_db.select(
        _db.users,
      )..where((u) => u.id.equals(item.vendedorId))).getSingle();

      final type = await (_db.select(
        _db.solicitationTypes,
      )..where((t) => t.id.equals(item.typeId))).getSingle();

      final subtype = await (_db.select(
        _db.solicitationSubtypes,
      )..where((t) => t.id.equals(item.subtypeId))).getSingle();

      result.add(
        AdminRequestListItem(
          id: item.id,

          vendedorNome: vendedor.nome,

          tipo: type.nome,

          subtipo: subtype.nome,

          valor: item.valor,

          status: item.status,
          valorCarregado: 0,

          createdAt: item.createdAt,
        ),
      );
    }

    return result;
  }

  // ===========================
  // APROVAR
  // ===========================

  Future<void> approveRequest({
    required int requestId,

    required int adminId,

    String? notaAdmin,
  }) async {
    await (_db.update(
      _db.solicitations,
    )..where((t) => t.id.equals(requestId))).write(
      SolicitationsCompanion(
        status: Value(SolicitationStatus.approved.value),
        notaAdmin: Value(notaAdmin),

        approvedAt: Value(DateTime.now()),

        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // ===========================
  // REJEITAR
  // ===========================

  Future<void> rejectRequest({
    required int requestId,

    required int adminId,

    String? notaAdmin,
  }) async {
    await (_db.update(
      _db.solicitations,
    )..where((t) => t.id.equals(requestId))).write(
      SolicitationsCompanion(
        status: Value(SolicitationStatus.rejected.value),
        notaAdmin: Value(notaAdmin),

        rejectedAt: Value(DateTime.now()),

        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // ===========================
  // ELIMINAR
  // ===========================

  Future<void> deleteRequest(int requestId) async {
    await (_db.delete(
      _db.solicitations,
    )..where((t) => t.id.equals(requestId))).go();
  }

  // ===========================
  // DETALHE
  // ===========================

  Future<Solicitation?> getRequestById(int requestId) async {
    return (_db.select(
      _db.solicitations,
    )..where((t) => t.id.equals(requestId))).getSingleOrNull();
  }

  Future<User?> getVendor(int vendedorId) async {
    return (_db.select(
      _db.users,
    )..where((u) => u.id.equals(vendedorId))).getSingleOrNull();
  }
  // ===========================
  // TIPOS
  // ===========================

  Future<List<SolicitationType>> getTypes() async {
    return await (_db.select(_db.solicitationTypes)).get();
  }

  Future<int> createType(String nome) async {
    return await _db
        .into(_db.solicitationTypes)
        .insert(SolicitationTypesCompanion.insert(nome: nome));
  }

  Future<void> deleteType(int id) async {
    await (_db.delete(
      _db.solicitationTypes,
    )..where((t) => t.id.equals(id))).go();

    await (_db.delete(
      _db.solicitationSubtypes,
    )..where((s) => s.typeId.equals(id))).go();
  }

  // ===========================
  // SUBTIPOS
  // ===========================

  Future<List<SolicitationSubtype>> getSubtypes(int typeId) async {
    return await (_db.select(
      _db.solicitationSubtypes,
    )..where((s) => s.typeId.equals(typeId))).get();
  }

  Future<int> createSubtype(int typeId, String nome) async {
    return await _db
        .into(_db.solicitationSubtypes)
        .insert(
          SolicitationSubtypesCompanion.insert(typeId: typeId, nome: nome),
        );
  }

  Future<void> deleteSubtype(int id) async {
    await (_db.delete(
      _db.solicitationSubtypes,
    )..where((s) => s.id.equals(id))).go();
  }
  // ===========================
  // VENDEDORES
  // ===========================

  Future<List<User>> getVendors() async {
    return (_db.select(
      _db.users,
    )..where((u) => u.tipo.equals('vendedor'))).get();
  }

  // ===========================
  // PERMISSÕES
  // ===========================

  Future<List<SolicitationPermission>> getVendorPermissions(
    int vendorId,
  ) async {
    return await (_db.select(
      _db.solicitationPermissions,
    )..where((p) => p.vendedorId.equals(vendorId))).get();
  }

  Future<void> savePermission({
    required int vendorId,
    required int typeId,
    required int subtypeId,
    required bool allowed,
  }) async {
    final existing =
        await (_db.select(_db.solicitationPermissions)..where(
              (p) =>
                  p.vendedorId.equals(vendorId) & p.subtypeId.equals(subtypeId),
            ))
            .getSingleOrNull();

    if (existing == null) {
      await _db
          .into(_db.solicitationPermissions)
          .insert(
            SolicitationPermissionsCompanion.insert(
              vendedorId: vendorId,
              subtypeId: subtypeId,
              permitido: Value(allowed),
            ),
          );
    } else {
      await (_db.update(_db.solicitationPermissions)
            ..where((p) => p.id.equals(existing.id)))
          .write(SolicitationPermissionsCompanion(permitido: Value(allowed)));
    }
  }

  /*Future<void> seedDefaultTypes() async {
    final existingTypes = await (_db.select(_db.solicitationTypes)).get();

    if (existingTypes.isNotEmpty) {
      return;
    }

    final typeId = await _db
        .into(_db.solicitationTypes)
        .insert(SolicitationTypesCompanion.insert(nome: 'Carregamento'));

    await _db.batch((batch) {
      batch.insert(
        _db.solicitationSubtypes,
        SolicitationSubtypesCompanion.insert(
          typeId: typeId,
          nome: 'Unitel Electrónico',
        ),
      );

      batch.insert(
        _db.solicitationSubtypes,
        SolicitationSubtypesCompanion.insert(
          typeId: typeId,
          nome: 'Africell Electrónico',
        ),
      );

      batch.insert(
        _db.solicitationSubtypes,
        SolicitationSubtypesCompanion.insert(typeId: typeId, nome: 'Zap'),
      );

      batch.insert(
        _db.solicitationSubtypes,
        SolicitationSubtypesCompanion.insert(typeId: typeId, nome: 'Aki'),
      );
    });
  }
*/
  Future<void> seedDefaultTypes() async {
    final existingTypes = await getTypes();

    final carregamentoExistente = existingTypes.any(
      (e) => e.nome.toLowerCase() == 'carregamento',
    );

    if (carregamentoExistente) {
      return;
    }

    final typeId = await createType('Carregamento');

    await createSubtype(typeId, 'Unitel Electrónico');
    await createSubtype(typeId, 'Africell Electrónico');
    await createSubtype(typeId, 'Zap');
    await createSubtype(typeId, 'Aki');
  }
}
