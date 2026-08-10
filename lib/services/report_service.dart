import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:meu_app/core/di/service_locator.dart';
import 'package:meu_app/models/report_open_result.dart';

import '../db/app_database.dart';
import 'database_service.dart';

class ReportProductDetail {
  final ReportProduct reportProduct;
  final Product product;

  ReportProductDetail({required this.reportProduct, required this.product});
}

class ReportService {
  final AppDatabase _db = locator<AppDatabase>();

  // STATUS
  static const int draft = 0;
  static const int submitted = 1;
  static const int validated = 2;
  static const int rejected = 3;

  // ==========================================================
  // REPORTS
  // ==========================================================

  Future<ReportOpenResult> createReport({
    required int gestorId,
    required int vendedorId,
    required DateTime reportDate,
  }) async {
    final reportDateString = reportDate.toIso8601String().split('T').first;
    final existing =
        await (_db.select(_db.reports)..where(
              (tbl) =>
                  tbl.vendedorId.equals(vendedorId) &
                  tbl.dataRelatorio.equals(reportDateString),
            ))
            .getSingleOrNull();

    if (existing != null) {
      switch (existing.status) {
        case draft:
          return ReportOpenResult(
            reportId: existing.id,
            action: ReportOpenAction.draftFound,
          );

        case submitted:
          return ReportOpenResult(
            reportId: existing.id,
            action: ReportOpenAction.submittedFound,
          );

        case validated:
          return ReportOpenResult(
            reportId: existing.id,
            action: ReportOpenAction.validatedFound,
          );

        default:
          return ReportOpenResult(
            reportId: existing.id,
            action: ReportOpenAction.draftFound,
          );
      }
    }

    // CRIAR NOVO RELATÓRIO
    final id = await _db
        .into(_db.reports)
        .insert(
          ReportsCompanion.insert(
            gestorId: gestorId,
            vendedorId: vendedorId,
            dataRelatorio: reportDateString,
            status: Value(draft),
            totalVendas: const Value(0),
            totalLucro: const Value(0),
            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );

    return ReportOpenResult(reportId: id, action: ReportOpenAction.created);
  }

  Future<Report?> getTodayReport(int vendedorId) async {
    final today = DateTime.now().toIso8601String().split('T').first;

    return (_db.select(_db.reports)..where(
          (tbl) =>
              tbl.vendedorId.equals(vendedorId) &
              tbl.dataRelatorio.equals(today),
        ))
        .getSingleOrNull();
  }

  Future<Report?> getReportById(int reportId) {
    return (_db.select(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).getSingleOrNull();
  }

  Future<List<Report>> getVendorReports(int vendedorId) {
    return (_db.select(_db.reports)
          ..where((tbl) => tbl.vendedorId.equals(vendedorId))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.dataRelatorio)]))
        .get();
  }

  Future<List<Report>> getManagerReports(int gestorId) {
    return (_db.select(_db.reports)
          ..where((tbl) => tbl.gestorId.equals(gestorId))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.dataRelatorio)]))
        .get();
  }

  // ==========================================================
  // REPORT PRODUCTS
  // ==========================================================

  Future<int> saveProductItem({
    required int reportId,
    required int productId,
    required int entrada,
    required int resto,
    required int saida,
    required int quantidadeVendida,
    required double precoUnitario,
    required double lucroUnitario,
    required double totalVendido,
    required double totalLucro,
  }) async {
    return await _db
        .into(_db.reportProducts)
        .insert(
          ReportProductsCompanion.insert(
            reportId: reportId,
            productId: productId,
            entrada: Value(entrada),
            resto: Value(resto),
            saida: Value(saida),
            quantidadeVendida: Value(quantidadeVendida),
            precoUnitario: Value(precoUnitario),
            lucroUnitario: Value(lucroUnitario),
            totalVendido: Value(totalVendido),
            totalLucro: Value(totalLucro),
          ),
        );
  }

  Future<List<ReportProduct>> getReportProducts(int reportId) {
    return (_db.select(
      _db.reportProducts,
    )..where((tbl) => tbl.reportId.equals(reportId))).get();
  }

  Future<int> duplicateReport({
    required int sourceReportId,
    required DateTime newDate,
  }) async {
    final source = await (_db.select(
      _db.reports,
    )..where((tbl) => tbl.id.equals(sourceReportId))).getSingle();

    final newReportId = await _db
        .into(_db.reports)
        .insert(
          ReportsCompanion.insert(
            gestorId: source.gestorId,

            vendedorId: source.vendedorId,

            dataRelatorio: newDate.toIso8601String().split('T').first,

            status: Value(draft),

            totalVendas: Value(source.totalVendas),

            totalLucro: Value(source.totalLucro),

            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );

    await _copyProducts(sourceReportId, newReportId);

    await _copyObservations(sourceReportId, newReportId);

    await _copyAttachments(sourceReportId, newReportId);

    return newReportId;
  }

  Future<void> _copyProducts(int sourceReportId, int newReportId) async {
    final products = await (_db.select(
      _db.reportProducts,
    )..where((tbl) => tbl.reportId.equals(sourceReportId))).get();

    for (final product in products) {
      await _db
          .into(_db.reportProducts)
          .insert(
            ReportProductsCompanion.insert(
              reportId: newReportId,

              productId: product.productId,

              entrada: Value(product.entrada),

              resto: Value(product.resto),

              saida: Value(product.saida),

              quantidadeVendida: Value(product.quantidadeVendida),

              precoUnitario: Value(product.precoUnitario),

              lucroUnitario: Value(product.lucroUnitario),

              totalVendido: Value(product.totalVendido),

              totalLucro: Value(product.totalLucro),
            ),
          );
    }
  }

  Future<void> _copyObservations(int sourceReportId, int newReportId) async {
    final entries = await (_db.select(
      _db.reportEntries,
    )..where((tbl) => tbl.reportId.equals(sourceReportId))).get();

    for (final entry in entries) {
      await _db
          .into(_db.reportEntries)
          .insert(
            ReportEntriesCompanion.insert(
              reportId: newReportId,

              categoriaId: entry.categoriaId,

              descricao: Value(entry.descricao),

              valor: Value(entry.valor),
            ),
          );
    }
  }

  Future<void> _copyAttachments(int sourceReportId, int newReportId) async {
    final attachments = await (_db.select(
      _db.reportAttachments,
    )..where((tbl) => tbl.reportId.equals(sourceReportId))).get();

    for (final attachment in attachments) {
      await _db
          .into(_db.reportAttachments)
          .insert(
            ReportAttachmentsCompanion.insert(
              reportId: newReportId,

              caminhoFicheiro: attachment.caminhoFicheiro,

              tipo: Value(attachment.tipo),

              createdAt: Value(DateTime.now().toIso8601String()),
            ),
          );
    }
  }

  Future<void> deleteProductItem(int id) async {
    await (_db.delete(
      _db.reportProducts,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  // ==========================================================
  // OBSERVAÇÕES
  // ==========================================================

  Future<int> saveObservation({
    required int reportId,
    required int categoriaId,
    required String descricao,
    required double valor,
  }) async {
    return await _db
        .into(_db.reportEntries)
        .insert(
          ReportEntriesCompanion.insert(
            reportId: reportId,
            categoriaId: categoriaId,
            descricao: Value(descricao),
            valor: Value(valor),
          ),
        );
  }

  Future<List<ReportEntry>> getObservations(int reportId) {
    return (_db.select(
      _db.reportEntries,
    )..where((tbl) => tbl.reportId.equals(reportId))).get();
  }

  Future<void> deleteObservation(int id) async {
    await (_db.delete(
      _db.reportEntries,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  // ==========================================================
  // COMPROVATIVOS
  // ==========================================================

  Future<int> saveAttachment({
    required int reportId,
    required String caminho,
    required String tipo,
  }) async {
    return await _db
        .into(_db.reportAttachments)
        .insert(
          ReportAttachmentsCompanion.insert(
            reportId: reportId,
            caminhoFicheiro: caminho,
            tipo: Value(tipo),
            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  Future<List<ReportAttachment>> getAttachments(int reportId) {
    return (_db.select(
      _db.reportAttachments,
    )..where((tbl) => tbl.reportId.equals(reportId))).get();
  }

  Future<void> deleteAttachment(int id) async {
    await (_db.delete(
      _db.reportAttachments,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> deleteAttachments(int reportId) async {
    await (_db.delete(
      _db.reportAttachments,
    )..where((tbl) => tbl.reportId.equals(reportId))).go();
  }
  // ==========================================================
  // RESTOS
  // ==========================================================

  Future<int> saveRemainder({
    required int reportId,
    required int origemReportId,
  }) async {
    return await _db
        .into(_db.reportRemainders)
        .insert(
          ReportRemaindersCompanion.insert(
            reportId: reportId,
            origemReportId: origemReportId,
          ),
        );
  }

  Future<List<ReportRemainder>> getRemainders(int reportId) {
    return (_db.select(
      _db.reportRemainders,
    )..where((tbl) => tbl.reportId.equals(reportId))).get();
  }

  Future<void> updateReportTotals(int reportId) async {
    final products = await (_db.select(
      _db.reportProducts,
    )..where((tbl) => tbl.reportId.equals(reportId))).get();

    double totalVendas = 0;
    double totalLucro = 0;

    for (final product in products) {
      totalVendas += product.totalVendido;

      totalLucro += product.totalLucro;
    }

    debugPrint('TOTAL VENDAS => $totalVendas');

    debugPrint('TOTAL LUCRO => $totalLucro');

    await (_db.update(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).write(
      ReportsCompanion(
        totalVendas: Value(totalVendas),

        totalLucro: Value(totalLucro),

        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }
  // ==========================================================
  // FINALIZAÇÃO
  // ==========================================================

  Future<void> submitReport(int reportId) async {
    await updateReportTotals(reportId);

    await (_db.update(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).write(
      ReportsCompanion(
        status: Value(submitted),

        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<void> validateReport({
    required int reportId,
    required int gestorId,
    String? comentario,
  }) async {
    await (_db.update(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).write(
      ReportsCompanion(
        status: const Value(validated),
        validadoPor: Value(gestorId),
        comentarioValidacao: Value(comentario),
        dataValidacao: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<void> rejectReport({
    required int reportId,
    required int gestorId,
    String? comentario,
  }) async {
    await (_db.update(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).write(
      ReportsCompanion(
        status: const Value(rejected),
        validadoPor: Value(gestorId),
        comentarioValidacao: Value(comentario),
        dataValidacao: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  // ==========================================================
  // HISTÓRICO
  // ==========================================================

  Future<int> addStatusHistory({
    required int reportId,
    required int utilizadorId,
    required int status,
    String? comentario,
  }) async {
    return await _db
        .into(_db.reportStatusHistory)
        .insert(
          ReportStatusHistoryCompanion.insert(
            reportId: reportId,
            utilizadorId: utilizadorId,
            status: status,
            comentario: Value(comentario),
            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  Future<List<ReportStatusHistoryData>> getStatusHistory(int reportId) {
    return (_db.select(
      _db.reportStatusHistory,
    )..where((tbl) => tbl.reportId.equals(reportId))).get();
  }

  // ==========================================================
  // ELIMINAR
  // ==========================================================

  Future<void> deleteReport(int reportId) async {
    // Produtos
    await (_db.delete(
      _db.reportProducts,
    )..where((tbl) => tbl.reportId.equals(reportId))).go();

    // Observações / Entradas
    await (_db.delete(
      _db.reportEntries,
    )..where((tbl) => tbl.reportId.equals(reportId))).go();

    // Anexos
    await (_db.delete(
      _db.reportAttachments,
    )..where((tbl) => tbl.reportId.equals(reportId))).go();

    // Restos
    await (_db.delete(
      _db.reportRemainders,
    )..where((tbl) => tbl.reportId.equals(reportId))).go();

    // Relatório
    await (_db.delete(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).go();
  }

  Future<void> updateCashData({
    required int reportId,
    required double dinheiroMao,
    required double fechoTpa,
    required double totalCaixa,
  }) async {
    await (_db.update(
      _db.reports,
    )..where((tbl) => tbl.id.equals(reportId))).write(
      ReportsCompanion(
        dinheiroMao: Value(dinheiroMao),
        fechoTpa: Value(fechoTpa),
        totalCaixa: Value(totalCaixa),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<User?> getReportVendor(int vendedorId) async {
    return (_db.select(
      _db.users,
    )..where((tbl) => tbl.id.equals(vendedorId))).getSingleOrNull();
  }

  Future<List<ReportProductDetail>> getReportProductDetails(
    int reportId,
  ) async {
    final reportProducts = await getReportProducts(reportId);
    debugPrint('REPORT ID => $reportId');

    debugPrint('REPORT PRODUCTS => ${reportProducts.length}');
    final result = <ReportProductDetail>[];
    final allProducts = await _db.select(_db.products).get();

    debugPrint('TOTAL PRODUTOS DB => ${allProducts.length}');

    for (final p in allProducts) {
      debugPrint(
        'PRODUTO DB => '
        'ID:${p.id} '
        'NOME:${p.nome}',
      );
    }
    for (final item in reportProducts) {
      debugPrint('PRODUTO ID => ${item.productId}');
      final product = await (_db.select(
        _db.products,
      )..where((tbl) => tbl.id.equals(item.productId))).getSingleOrNull();
      debugPrint('PRODUCT ENCONTRADO => ${product?.nome}');
      if (product != null) {
        result.add(ReportProductDetail(reportProduct: item, product: product));
      }
    }

    return result;
  }

  Future<void> debugReportsTable() async {
    final reports = await _db.select(_db.reports).get();

    for (final r in reports) {
      debugPrint('''
ID: ${r.id}
VENDEDOR: ${r.vendedorId}
STATUS: ${r.status}
TOTAL_VENDAS: ${r.totalVendas}
TOTAL_LUCRO: ${r.totalLucro}
DATA: ${r.dataRelatorio}
------------------
''');
    }
  }

  Future<void> recalculateAllReports() async {
    final reports = await _db.select(_db.reports).get();

    for (final report in reports) {
      await updateReportTotals(report.id);
    }
  }
}
