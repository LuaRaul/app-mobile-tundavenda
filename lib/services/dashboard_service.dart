import 'package:drift/drift.dart';
import 'package:meu_app/core/di/service_locator.dart';
import 'package:meu_app/widgets/dashboard/dashboard_recent_reports.dart';

import '../db/app_database.dart';

class DashboardMetrics {
  final double vendasHoje;
  final int relatoriosHoje;
  final int produtosAtivos;
  final int vendedoresAtivos;

  DashboardMetrics({
    required this.vendasHoje,
    required this.relatoriosHoje,
    required this.produtosAtivos,
    required this.vendedoresAtivos,
  });
}

class DashboardStatisticsData {
  final String melhorVendedor;
  final double totalVendas;

  final String produtoMaisVendido;
  final int quantidadeVendida;

  DashboardStatisticsData({
    required this.melhorVendedor,
    required this.totalVendas,
    required this.produtoMaisVendido,
    required this.quantidadeVendida,
  });
}

class ChartItem {
  final String label;
  final double value;

  ChartItem({required this.label, required this.value});
}

class DashboardRecentReportItem {
  final Report report;
  final User vendedor;

  DashboardRecentReportItem({required this.report, required this.vendedor});
}

class DashboardService {
  final AppDatabase _db = locator<AppDatabase>();

  Future<DashboardMetrics> getMetrics() async {
    final today = DateTime.now().toIso8601String().substring(0, 10);

    final reports = await _db.select(_db.reports).get();

    final reportsHoje = reports.where((r) => r.dataRelatorio.startsWith(today));

    double vendasHoje = 0;

    for (final report in reportsHoje) {
      vendasHoje += report.totalVendas;
    }

    final produtos = await _db.select(_db.products).get();

    final vendedores = await (_db.select(
      _db.users,
    )..where((u) => u.tipo.equals('vendedor'))).get();

    return DashboardMetrics(
      vendasHoje: vendasHoje,
      relatoriosHoje: reportsHoje.length,
      produtosAtivos: produtos.length,
      vendedoresAtivos: vendedores.length,
    );
  }

  Future<List<DashboardRecentReportItem>> getRecentReports() async {
    final reports =
        await (_db.select(_db.reports)
              ..orderBy([(r) => OrderingTerm.desc(r.createdAt)])
              ..limit(5))
            .get();

    final result = <DashboardRecentReportItem>[];

    for (final report in reports) {
      final vendedor = await (_db.select(
        _db.users,
      )..where((u) => u.id.equals(report.vendedorId))).getSingleOrNull();

      if (vendedor != null) {
        result.add(
          DashboardRecentReportItem(report: report, vendedor: vendedor),
        );
      }
    }

    return result;
  }

  Future<DashboardStatisticsData> getStatistics() async {
    final reports = await _db.select(_db.reports).get();

    final users = await _db.select(_db.users).get();

    final reportProducts = await _db.select(_db.reportProducts).get();

    final products = await _db.select(_db.products).get();

    // ======================
    // MELHOR VENDEDOR
    // ======================

    final vendedorTotals = <int, double>{};

    for (final report in reports) {
      vendedorTotals.update(
        report.vendedorId,
        (value) => value + report.totalVendas,
        ifAbsent: () => report.totalVendas,
      );
    }

    int? bestVendorId;
    double bestVendorSales = 0;

    vendedorTotals.forEach((vendorId, total) {
      if (total > bestVendorSales) {
        bestVendorSales = total;
        bestVendorId = vendorId;
      }
    });

    String bestVendorName = '-';

    if (bestVendorId != null) {
      final vendor = users.where((u) => u.id == bestVendorId).firstOrNull;

      if (vendor != null) {
        bestVendorName = vendor.nome;
      }
    }

    // ======================
    // PRODUTO MAIS VENDIDO
    // ======================

    final productTotals = <int, int>{};

    for (final item in reportProducts) {
      productTotals.update(
        item.productId,
        (value) => value + item.quantidadeVendida,
        ifAbsent: () => item.quantidadeVendida,
      );
    }

    int? bestProductId;
    int bestQuantity = 0;

    productTotals.forEach((productId, quantity) {
      if (quantity > bestQuantity) {
        bestQuantity = quantity;
        bestProductId = productId;
      }
    });

    String bestProductName = '-';

    if (bestProductId != null) {
      final product = products.where((p) => p.id == bestProductId).firstOrNull;

      if (product != null) {
        bestProductName = product.nome;
      }
    }

    return DashboardStatisticsData(
      melhorVendedor: bestVendorName,

      totalVendas: bestVendorSales,

      produtoMaisVendido: bestProductName,

      quantidadeVendida: bestQuantity,
    );
  }

  Future<List<ChartItem>> getSalesLast7Days() async {
    final reports = await _db.select(_db.reports).get();

    final result = <ChartItem>[];

    for (int i = 6; i >= 0; i--) {
      final day = DateTime.now().subtract(Duration(days: i));

      double total = 0;

      for (final report in reports) {
        final reportDate = DateTime.parse(report.dataRelatorio);

        if (reportDate.year == day.year &&
            reportDate.month == day.month &&
            reportDate.day == day.day) {
          total += report.totalVendas;
        }
      }

      result.add(ChartItem(label: '${day.day}/${day.month}', value: total));
    }

    return result;
  }

  Future<List<ChartItem>> getTopVendors() async {
    final reports = await _db.select(_db.reports).get();

    final users = await _db.select(_db.users).get();

    final totals = <int, double>{};

    for (final report in reports) {
      totals.update(
        report.vendedorId,
        (v) => v + report.totalVendas,
        ifAbsent: () => report.totalVendas,
      );
    }

    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sorted.take(5).map((e) {
      final user = users.firstWhere((u) => u.id == e.key);

      return ChartItem(label: user.nome, value: e.value);
    }).toList();
  }

  Future<List<ChartItem>> getTopProducts() async {
    final products = await _db.select(_db.products).get();

    final reportProducts = await _db.select(_db.reportProducts).get();

    final totals = <int, int>{};

    for (final item in reportProducts) {
      totals.update(
        item.productId,
        (v) => v + item.quantidadeVendida,
        ifAbsent: () => item.quantidadeVendida,
      );
    }

    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sorted.take(5).map((e) {
      final product = products.firstWhere((p) => p.id == e.key);

      return ChartItem(label: product.nome, value: e.value.toDouble());
    }).toList();
  }
}
