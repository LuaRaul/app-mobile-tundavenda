import 'package:flutter/material.dart';
import 'package:meu_app/screens/vendor_dashboard/vendor_main_screen.dart';
import 'package:meu_app/screens/vendor_reports/create_report_screen.dart';
import 'package:meu_app/screens/vendor_reports/report_details_screen.dart';

import '../../db/app_database.dart';
import '../../services/auth_service.dart';
import '../../services/report_service.dart';

import '../../widgets/vendor_reports/report_history_card.dart';
import '../../widgets/vendor_reports/report_history_filter.dart';

class ReportsHistoryScreen extends StatefulWidget {
  const ReportsHistoryScreen({super.key});

  @override
  State<ReportsHistoryScreen> createState() => _ReportsHistoryScreenState();
}

class _ReportsHistoryScreenState extends State<ReportsHistoryScreen> {
  final ReportService _reportService = ReportService();

  final AuthService _auth = AuthService();

  bool isLoading = true;

  int? vendedorId;

  DateTime? selectedDate;

  List<Report> reports = [];

  List<Report> filteredReports = [];

  @override
  void initState() {
    super.initState();

    initialize();
  }

  Future<void> initialize() async {
    try {
      final user = await _auth.getCurrentUser();

      if (user == null) {
        return;
      }

      vendedorId = int.tryParse(user['id'].toString());
      debugPrint('VENDEDOR LOGADO => $vendedorId');
      await loadReports();
    } catch (e) {
      debugPrint('ERRO INITIALIZE REPORTS: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> editReport(Report report) async {
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            VendorMainScreen(initialIndex: 1, editReportId: report.id),
      ),
    );

    await loadReports();
  }

  Future<void> duplicateReport(Report report) async {
    final date = await showDatePicker(
      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime(2025),

      lastDate: DateTime.now(),
    );

    if (date == null) {
      return;
    }

    await _reportService.duplicateReport(
      sourceReportId: report.id,

      newDate: date,
    );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Relatório duplicado com sucesso')),
    );

    await loadReports();
  }

  Future<void> deleteReport(Report report) async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: const Text('Eliminar Relatório'),

          content: Text('Pretende eliminar o relatório #${report.id}?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },

              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },

              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirm != true) {
      return;
    }

    await _reportService.deleteReport(report.id);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Relatório eliminado')));

    await loadReports();
  }

  Future<void> loadReports() async {
    await _reportService.debugReportsTable();
    try {
      if (vendedorId == null) {
        return;
      }
      debugPrint('VENDEDOR LOGADO => $vendedorId');
      final user = await _auth.getCurrentUser();

      debugPrint('USER => $user');
      final result = await _reportService.getVendorReports(vendedorId!);
      debugPrint('RELATÓRIOS ENCONTRADOS: ${result.length}');

      debugPrint('RELATÓRIOS ENCONTRADOS => ${result.length}');

      for (final report in result) {
        debugPrint(
          'REPORT => '
          'ID:${report.id} '
          'VENDEDOR:${report.vendedorId} '
          'STATUS:${report.status}',
        );
      }
      for (final report in result) {
        debugPrint(
          'REPORT => '
          'ID:${report.id} '
          'VENDEDOR:${report.vendedorId} '
          'STATUS:${report.status} '
          'DATA:${report.dataRelatorio}',
        );
      }
      for (final report in result) {
        debugPrint('REPORT => ID: ${report.id} | STATUS: ${report.status}');
      }
      if (!mounted) return;

      setState(() {
        reports = result;

        filteredReports = result;

        isLoading = false;
      });
    } catch (e) {
      debugPrint('ERRO LOAD REPORTS: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
    );

    if (picked == null) {
      return;
    }

    final result = reports.where((report) {
      final reportDate = DateTime.parse(report.dataRelatorio);

      return reportDate.year == picked.year &&
          reportDate.month == picked.month &&
          reportDate.day == picked.day;
    }).toList();

    setState(() {
      selectedDate = picked;

      filteredReports = result;
    });
  }

  void clearFilters() {
    setState(() {
      selectedDate = null;

      filteredReports = reports;
    });
  }

  Future<void> refresh() async {
    await loadReports();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refresh,

          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),

            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
                    ),

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,

                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.20),

                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },

                              icon: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          const Expanded(
                            child: Text(
                              'Meus Relatórios',

                              style: TextStyle(
                                color: Colors.white,

                                fontSize: 24,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Histórico de relatórios enviados',

                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: ReportHistoryFilter(
                    selectedDate: selectedDate,

                    onSelectDate: selectDate,

                    onClear: clearFilters,
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),

                  child: Row(
                    children: [
                      const Text(
                        'Últimos Relatórios',

                        style: TextStyle(
                          fontSize: 20,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      Text(
                        '${filteredReports.length}',

                        style: const TextStyle(
                          color: Color(0xFF2563EB),

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              if (filteredReports.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,

                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Container(
                          width: 90,
                          height: 90,

                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF4FF),

                            borderRadius: BorderRadius.circular(24),
                          ),

                          child: const Icon(
                            Icons.description_outlined,

                            size: 44,

                            color: Color(0xFF2563EB),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          'Nenhum relatório encontrado',

                          style: TextStyle(
                            fontSize: 18,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Crie o seu primeiro relatório na aba Novo.',

                          textAlign: TextAlign.center,

                          style: TextStyle(color: Color(0xFF6B7280)),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),

                  sliver: SliverList.builder(
                    itemCount: filteredReports.length,

                    itemBuilder: (context, index) {
                      final report = filteredReports[index];

                      /*debugPrint(
                        'RENDERIZANDO CARD => '
                        'ID:${report.id} '
                        'STATUS:${report.status}',
                      );*/
                      debugPrint(
                        'REPORT => ID:${report.id} '
                        'VENDAS:${report.totalVendas} '
                        'LUCRO:${report.totalLucro}',
                      );
                      return ReportHistoryCard(
                        report: report,

                        onTap: () {
                          debugPrint('ABRINDO RELATÓRIO => ${report.id}');
                          debugPrint(
                            'ABRINDO REPORT => '
                            'ID:${report.id} '
                            'VENDEDOR:${report.vendedorId}',
                          );
                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) =>
                                  ReportDetailsScreen(reportId: report.id),
                            ),
                          );
                        },
                        onActionSelected: (action) async {
                          switch (action) {
                            case 'edit':
                              await editReport(report);
                              break;

                            case 'duplicate':
                              await duplicateReport(report);
                              break;

                            case 'delete':
                              await deleteReport(report);
                              break;
                          }
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
