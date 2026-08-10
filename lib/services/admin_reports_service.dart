import 'package:meu_app/core/di/service_locator.dart';

import '../db/app_database.dart';
import 'package:drift/drift.dart';

class AdminVendorFilterItem {
  final int id;
  final String nome;

  AdminVendorFilterItem({required this.id, required this.nome});
}

class AdminReportListItem {
  final int id;

  final String vendedorNome;

  final String dataRelatorio;

  final double totalVendas;

  final double totalLucro;

  final int totalItens;

  final int status;

  AdminReportListItem({
    required this.id,
    required this.vendedorNome,
    required this.dataRelatorio,
    required this.totalVendas,
    required this.totalLucro,
    required this.totalItens,
    required this.status,
  });
}

class AdminReportsStatsData {
  final int pendentes;
  final int validados;
  final int hoje;

  AdminReportsStatsData({
    required this.pendentes,
    required this.validados,
    required this.hoje,
  });
}

class AdminReportsService {
  final AppDatabase _db = locator<AppDatabase>();

  Future<List<AdminVendorFilterItem>> getVendors() async {
    final users = await (_db.select(
      _db.users,
    )..where((u) => u.tipo.equals('vendedor'))).get();

    return users
        .map((e) => AdminVendorFilterItem(id: e.id, nome: e.nome))
        .toList();
  }

  Future<AdminReportsStatsData> getDashboardStats() async {
    final reports = await _db.select(_db.reports).get();

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final pendentes = reports.where((r) => r.status == 1).length;

    final validados = reports.where((r) => r.status == 2).length;

    final hoje = reports.where((r) => r.dataRelatorio.startsWith(today)).length;

    return AdminReportsStatsData(
      pendentes: pendentes,
      validados: validados,
      hoje: hoje,
    );
  }

  Future<List<AdminReportListItem>> getIndividualReports({
    DateTime? selectedDate,
    int? selectedVendorId,
    bool showAllDays = false,
  }) async {
    final reports = await _db.select(_db.reports).get();

    final users = await _db.select(_db.users).get();

    final reportProducts = await _db.select(_db.reportProducts).get();

    final result = <AdminReportListItem>[];

    for (final report in reports) {
      if (!showAllDays && selectedDate != null) {
        final reportDate = DateTime.parse(report.dataRelatorio);

        if (reportDate.year != selectedDate.year ||
            reportDate.month != selectedDate.month ||
            reportDate.day != selectedDate.day) {
          continue;
        }
      }

      if (selectedVendorId != null && report.vendedorId != selectedVendorId) {
        continue;
      }

      final user = users.where((u) => u.id == report.vendedorId).firstOrNull;

      if (user == null) {
        continue;
      }

      final reportItems = reportProducts.where(
        (item) => item.reportId == report.id,
      );

      int totalItens = 0;

      for (final item in reportItems) {
        totalItens += item.saida;
      }

      result.add(
        AdminReportListItem(
          id: report.id,

          vendedorNome: user.nome,

          dataRelatorio: report.dataRelatorio,

          totalVendas: report.totalVendas,

          totalLucro: report.totalLucro,

          totalItens: totalItens,

          status: report.status,
        ),
      );
    }

    result.sort((a, b) => b.id.compareTo(a.id));

    return result;
  }

  Future<Report?> getReport(int reportId) async {
    return (_db.select(
      _db.reports,
    )..where((r) => r.id.equals(reportId))).getSingleOrNull();
  }

  Future<void> validateReport(int reportId) async {
    await (_db.update(_db.reports)..where((r) => r.id.equals(reportId))).write(
      ReportsCompanion(
        status: const Value(2),

        dataValidacao: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<void> rejectReport(int reportId) async {
    await (_db.update(_db.reports)..where((r) => r.id.equals(reportId))).write(
      ReportsCompanion(
        status: const Value(3),

        dataValidacao: Value(DateTime.now().toIso8601String()),
      ),
    );
  }
}
