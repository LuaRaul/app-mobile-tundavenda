import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meu_app/screens/vendor_dashboard/vendor_main_screen.dart';

import '../../services/auth_service.dart';
import '../login_screen.dart';
import '../../services/report_service.dart';
import '../../models/report.dart';
import '../vendor_reports/reports_history_screen.dart';
import '../vendor_reports/create_report_screen.dart';
import '../vendor_reports/report_details_screen.dart';

class VendorDashboardScreen extends StatefulWidget {
  final Function(int)? onChangeTab;

  const VendorDashboardScreen({super.key, this.onChangeTab});
  @override
  State<VendorDashboardScreen> createState() => _VendorDashboardScreenState();
}

class _VendorDashboardScreenState extends State<VendorDashboardScreen> {
  final AuthService _auth = AuthService();
  final ReportService _reportService = ReportService();

  bool isLoading = true;

  double totalVendas = 0;

  int totalRelatorios = 0;

  bool temRelatorioHoje = false;

  List<dynamic> ultimosRelatorios = [];
  String nome = 'Vendedor';

  String dataHoje = '';

  @override
  void initState() {
    super.initState();

    _loadUser();

    _loadDate();
    _initializeDashboard();
  }

  Future<void> _initializeDashboard() async {
    await _loadUser();
    await _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    try {
      debugPrint('DASHBOARD 1');

      final user = await _auth.getCurrentUser();

      debugPrint('DASHBOARD 2');

      if (user == null) {
        setState(() {
          isLoading = false;
        });
        return;
      }

      final vendedorId = int.parse(user['id'].toString());

      debugPrint('VENDEDOR: $vendedorId');

      final reports = await _reportService.getVendorReports(vendedorId);

      debugPrint('REPORTS: ${reports.length}');

      final reportHoje = await _reportService.getTodayReport(vendedorId);

      debugPrint('REPORT HOJE: ${reportHoje?.id}');

      double vendas = 0;

      for (final report in reports) {
        vendas += report.totalVendas;
      }

      if (!mounted) return;

      setState(() {
        totalVendas = vendas;
        totalRelatorios = reports.length;
        temRelatorioHoje = reportHoje != null;
        ultimosRelatorios = reports.take(5).toList();
        isLoading = false;
      });
    } catch (e, s) {
      debugPrint('ERRO DASHBOARD');
      debugPrint(e.toString());
      debugPrint(s.toString());

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadUser() async {
    final user = await _auth.getCurrentUser();

    if (user == null) return;

    final nomeCompleto = user['nome']?.toString() ?? '';

    final primeiroNome = nomeCompleto.trim().split(' ').first;

    if (!mounted) return;

    setState(() {
      nome = primeiroNome;
    });
  }

  void _loadDate() {
    final agora = DateTime.now();

    final formatter = DateFormat("EEEE, d 'de' MMMM", 'pt_PT');

    dataHoje = formatter.format(agora);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadDashboard,

          child: SingleChildScrollView(
            child: Column(
              children: [
                // HEADER
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
                    ),

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(28),

                      bottomRight: Radius.circular(28),
                    ),
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              'Olá, $nome 👋',

                              style: const TextStyle(
                                color: Colors.white,

                                fontSize: 24,

                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            const Text(
                              'Vendedor',

                              style: TextStyle(
                                color: Colors.white70,

                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {},

                        icon: const Icon(
                          Icons.notifications_none,

                          color: Colors.white,
                        ),
                      ),

                      IconButton(
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,

                            builder: (_) => AlertDialog(
                              title: const Text('Terminar sessão'),

                              content: const Text(
                                'Pretende realmente sair da aplicação?',
                              ),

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

                                  child: const Text('Sair'),
                                ),
                              ],
                            ),
                          );

                          if (confirm != true) {
                            return;
                          }

                          await _auth.logout();

                          if (!mounted) return;

                          Navigator.pushAndRemoveUntil(
                            context,

                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),

                            (route) => false,
                          );
                        },

                        icon: const Icon(Icons.logout, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [
                      // CARD HOJE
                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(18),

                          border: Border.all(color: const Color(0xFFE5E7EB)),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              'Hoje',

                              style: TextStyle(
                                fontSize: 18,

                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              dataHoje,

                              style: const TextStyle(color: Color(0xFF6B7280)),
                            ),

                            const SizedBox(height: 14),

                            Container(
                              padding: const EdgeInsets.all(12),

                              decoration: BoxDecoration(
                                color: const Color(0xFFF9FAFB),

                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: Row(
                                children: [
                                  Icon(
                                    temRelatorioHoje
                                        ? Icons.check_circle_outline
                                        : Icons.info_outline,
                                    color: const Color(0xFF2563EB),
                                  ),

                                  const SizedBox(width: 8),

                                  Expanded(
                                    child: Text(
                                      temRelatorioHoje
                                          ? 'Relatório de hoje já criado'
                                          : 'Ainda não criou o relatório de hoje',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ESTATÍSTICAS
                      Row(
                        children: [
                          Expanded(
                            child: _statCard(
                              title: 'Total Vendas',

                              value: '${totalVendas.toStringAsFixed(0)} Kz',
                              icon: Icons.attach_money,
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: _statCard(
                              title: 'Relatórios',

                              value: totalRelatorios.toString(),
                              icon: Icons.description_outlined,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // BOTÃO
                      SizedBox(
                        width: double.infinity,
                        height: 52,

                        child: ElevatedButton.icon(
                          onPressed: () {
                            widget.onChangeTab?.call(1);
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),

                          icon: const Icon(Icons.add, color: Colors.white),

                          label: const Text(
                            'Criar Relatório do Dia',

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        children: [
                          const Text(
                            'Últimos Relatórios',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Spacer(),

                          TextButton(
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ReportsHistoryScreen(),
                                ),
                              );

                              _loadDashboard();
                            },
                            child: const Text('Ver todos'),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      ...ultimosRelatorios.map((report) => _reportTile(report)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF2563EB)),

          const SizedBox(height: 10),

          Text(
            value,

            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 4),

          Text(title, style: const TextStyle(color: Color(0xFF6B7280))),
        ],
      ),
    );
  }

  String _statusText(int status) {
    switch (status) {
      case 0:
        return 'Rascunho';
      case 1:
        return 'Submetido';
      case 2:
        return 'Validado';
      default:
        return 'Desconhecido';
    }
  }

  Widget _reportTile(dynamic report) {
    final data = DateFormat(
      'dd/MM/yyyy',
    ).format(DateTime.parse(report.dataRelatorio));

    return InkWell(
      borderRadius: BorderRadius.circular(16),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ReportDetailsScreen(reportId: report.id),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 10),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: Row(
          children: [
            const Icon(Icons.description_outlined, color: Color(0xFF2563EB)),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    data,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    _statusText(report.status),
                    style: const TextStyle(color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,

              children: [
                Text(
                  '${report.totalVendas.toStringAsFixed(0)} Kz',
                  style: const TextStyle(
                    color: Color(0xFF2563EB),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                const Icon(Icons.chevron_right, color: Color(0xFF6B7280)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
