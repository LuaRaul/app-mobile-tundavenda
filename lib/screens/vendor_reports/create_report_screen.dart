import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meu_app/models/report_open_result.dart';
import 'package:meu_app/services/auth_service.dart';

import '../../services/report_service.dart';
import '../../services/product_service.dart';

import '../../widgets/vendor_reports/report_header.dart';
import '../../widgets/vendor_reports/report_date_card.dart';
import '../../widgets/vendor_reports/report_remainder_card.dart';
import '../../widgets/vendor_reports/report_search_field.dart';
import '../../widgets/vendor_reports/report_category_tabs.dart';
import '../../widgets/vendor_reports/report_product_tile.dart';
import '../../widgets/vendor_reports/report_cash_section.dart';
import '../../widgets/vendor_reports/report_observations_section.dart';
import '../../widgets/vendor_reports/report_receipts_section.dart';
import '../../widgets/vendor_reports/report_total_card.dart';
import '../../widgets/vendor_reports/report_finish_button.dart';
import '../vendor_dashboard/vendor_main_screen.dart';

class CreateReportScreen extends StatefulWidget {
  final int? reportId;

  const CreateReportScreen({super.key, this.reportId});

  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  final AuthService _auth = AuthService();
  DateTime selectedDate = DateTime.now();
  int? gestorId;

  int? vendedorId;
  final ReportService _reportService = ReportService();

  final ProductService _productService = ProductService();

  final TextEditingController searchController = TextEditingController();
  double totalVendas = 0;

  double totalLucro = 0;

  double totalCaixa = 0;
  double dinheiroMao = 0;

  double fechoTpa = 0;

  bool isLoading = true;

  int? reportId;

  String selectedCategory = 'Todos';

  List<Map<String, dynamic>> products = [];
  List<String> receipts = [];
  List<Map<String, dynamic>> filteredProducts = [];
  final Map<int, Map<String, dynamic>> reportProducts = {};
  final List<String> categories = ['Todos', 'Recargas', 'Cartões', 'Produtos'];
  final Map<String, int> categoryCounts = {
    'Todos': 35,

    'Recargas': 3,

    'Cartões': 6,

    'Produtos': 26,
  };

  List<ReportObservationItem> observations = [];
  @override
  void initState() {
    super.initState();
    print('INIT');

    initialize();
    print('DEPOIS INITIALIZE');
  }

  void updateProductData({
    required int productId,
    required int entrada,
    required int resto,
    required int saida,
    required double lucro,
    required double totalVendido,
  }) {
    reportProducts[productId] = {
      'entrada': entrada,

      'resto': resto,

      'saida': saida,

      'lucro': lucro,

      'totalVendido': totalVendido,
    };

    double vendas = 0;

    double lucros = 0;

    for (final item in reportProducts.values) {
      vendas += item['totalVendido'];

      lucros += item['lucro'];
    }

    setState(() {
      totalVendas = vendas;

      totalLucro = lucros;
    });
    debugPrint(reportProducts.toString());
  }

  String _categoriaNome(int categoriaId) {
    switch (categoriaId) {
      case 1:
        return 'Compra';

      case 2:
        return 'Produto Vendido';

      case 3:
        return 'TPA';

      case 4:
        return 'Combustível';

      case 5:
        return 'Alimentação';

      default:
        return 'Outros';
    }
  }

  Future<bool> showExistingReportDialog({required String status}) async {
    final result = await showDialog<bool>(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: const Text('Relatório Existente'),

          content: Text(
            'Já existe um relatório '
            '$status para esta data.\n\n'
            'Pretende abrir o relatório existente?',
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

              child: const Text('Abrir'),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  Future<void> selectReportDate() async {
    final picked = await showDatePicker(
      context: context,

      initialDate: selectedDate,

      firstDate: DateTime(2025),

      lastDate: DateTime.now(),
    );

    if (picked == null) {
      return;
    }

    setState(() {
      selectedDate = picked;

      isLoading = true;
    });

    await initialize();
  }

  Future<void> initialize() async {
    final user = await _auth.getCurrentUser();

    if (user == null) {
      return;
    }

    vendedorId = int.parse(user['id'].toString());
    if (widget.reportId != null) {
      await loadReportForEdit();
    }
    gestorId = int.parse(user['gestorId'].toString());

    debugPrint('GESTOR => $gestorId');
    debugPrint('VENDEDOR => $vendedorId');

    try {
      /*if (widget.reportId == null) {
        final result = await _reportService.createReport(
          gestorId: gestorId!,
          vendedorId: vendedorId!,
          reportDate: selectedDate,
        );
        if (result.action == ReportOpenAction.submittedFound) {
          final open = await showExistingReportDialog(status: 'submetido');

          if (!open) {
            if (mounted) {
              Navigator.pop(context);
            }

            return;
          }
        }
        if (result.action == ReportOpenAction.validatedFound) {
          final open = await showExistingReportDialog(status: 'validado');

          if (!open) {
            if (mounted) {
              Navigator.pop(context);
            }

            return;
          }
        }
        reportId = result.reportId;
      } else {
        reportId = widget.reportId;
      }*/

      if (widget.reportId != null) {
        reportId = widget.reportId;

        await loadReportForEdit();
      }
      debugPrint(
        'CRIANDO REPORT => '
        'GESTOR:$gestorId '
        'VENDEDOR:$vendedorId '
        'REPORT:$reportId',
      );

      final loadedProducts = await _productService.getProductsByVendor(
        vendedorId!,
      );
      debugPrint('TOTAL PRODUTOS: ${loadedProducts.length}');

      for (final product in loadedProducts) {
        debugPrint(
          'PRODUTO => '
          'ID:${product['id']} '
          'NOME:${product['nome']} '
          'TIPO:${product['tipo']}',
        );
      }

      if (loadedProducts.isEmpty) {
        if (!mounted) return;

        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Nenhum produto cadastrado. '
              'Cadastre produtos primeiro.',
            ),
          ),
        );

        return;
      }

      final recargas = loadedProducts
          .where((p) => p['tipo'].toString().toLowerCase() == 'recargas')
          .length;

      final cartoes = loadedProducts
          .where((p) => p['tipo'].toString().toLowerCase() == 'cartões')
          .length;

      final produtos = loadedProducts
          .where((p) => p['tipo'].toString().toLowerCase() == 'produtos')
          .length;

      if (!mounted) return;

      setState(() {
        products = loadedProducts;

        filteredProducts = loadedProducts;

        categoryCounts.clear();

        categoryCounts['Todos'] = loadedProducts.length;

        categoryCounts['Recargas'] = recargas;

        categoryCounts['Cartões'] = cartoes;

        categoryCounts['Produtos'] = produtos;

        isLoading = false;
      });
    } catch (e, stackTrace) {
      debugPrint('ERRO CREATE REPORT: $e');

      debugPrint(stackTrace.toString());

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao carregar produtos: $e')));
    }
  }

  void filterProducts(String value) {
    final query = value.toLowerCase();

    setState(() {
      filteredProducts = products.where((product) {
        final nome = product['nome'].toString().toLowerCase();

        final tipo = product['tipo'].toString().toLowerCase();

        bool matchCategory = true;

        if (selectedCategory != 'Todos') {
          matchCategory = tipo == selectedCategory.toLowerCase();
        }

        return nome.contains(query) && matchCategory;
      }).toList();
    });
  }

  double calculateTotal() {
    double total = 0;

    return total;
  }

  int getCategoriaId(String categoria) {
    switch (categoria) {
      case 'Compra':
        return 1;

      case 'Produto Vendido':
        return 2;

      case 'TPA':
        return 3;

      case 'Combustível':
        return 4;

      case 'Alimentação':
        return 5;

      default:
        return 6;
    }
  }

  Future<void> finalizeReport() async {
    try {
      if (reportId == null) {
        final result = await _reportService.createReport(
          gestorId: gestorId!,
          vendedorId: vendedorId!,
          reportDate: selectedDate,
        );

        reportId = result.reportId;
      }

      //
      // PRODUTOS
      //

      for (final item in reportProducts.entries) {
        final productId = item.key;

        final data = item.value;

        final matchingProducts = products.where((p) => p['id'] == productId);

        if (matchingProducts.isEmpty) {
          debugPrint('PRODUTO NÃO ENCONTRADO => $productId');
          continue;
        }

        final product = matchingProducts.first;

        if (product.isEmpty) {
          continue;
        }

        await _reportService.saveProductItem(
          reportId: reportId!,
          productId: productId,

          entrada: (data['entrada'] ?? 0) as int,
          resto: (data['resto'] ?? 0) as int,
          saida: (data['saida'] ?? 0) as int,

          quantidadeVendida: (data['saida'] ?? 0) as int,

          precoUnitario: (product['precoVenda'] ?? 0).toDouble(),

          lucroUnitario: 0,

          totalVendido: (data['totalVendido'] ?? 0).toDouble(),

          totalLucro: (data['lucro'] ?? 0).toDouble(),
        );

        debugPrint('PRODUTO GRAVADO => $productId');
      }

      //
      // OBSERVAÇÕES
      //
      debugPrint('SALVANDO ${observations.length} OBSERVAÇÕES');

      for (final obs in observations) {
        await _reportService.saveObservation(
          reportId: reportId!,

          categoriaId: getCategoriaId(obs.categoria),

          descricao: obs.descricao,

          valor: obs.valor,
        );

        debugPrint('OBSERVAÇÃO GRAVADA => ${obs.categoria}');
      }

      //
      // ANEXOS
      //
      debugPrint('SALVANDO ${receipts.length} ANEXOS');
      //
      // ANEXOS
      //

      if (widget.reportId != null) {
        await _reportService.deleteAttachments(reportId!);
      }

      debugPrint('SALVANDO ${receipts.length} ANEXOS');

      for (final receipt in receipts.toSet()) {
        await _reportService.saveAttachment(
          reportId: reportId!,
          caminho: receipt,
          tipo: 'imagem',
        );

        debugPrint('ANEXO GRAVADO => $receipt');
      }

      await _reportService.updateCashData(
        reportId: reportId!,
        dinheiroMao: dinheiroMao,
        fechoTpa: fechoTpa,
        totalCaixa: totalCaixa,
      );

      //
      // SUBMETER
      //
      await _reportService.submitReport(reportId!);
      final report = await _reportService.getReportById(reportId!);

      //
      // VALIDAÇÃO
      //
      final savedProducts = await _reportService.getReportProducts(reportId!);

      final savedObservations = await _reportService.getObservations(reportId!);

      final savedAttachments = await _reportService.getAttachments(reportId!);

      if (!mounted) return;
      if (!mounted) return;

      setState(() {
        reportId = null;

        reportProducts.clear();

        receipts.clear();

        observations.clear();

        searchController.clear();

        totalVendas = 0;

        totalLucro = 0;

        totalCaixa = 0;

        dinheiroMao = 0;

        fechoTpa = 0;
      });

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFFE8F5E9),
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 40,
                    ),
                  ),

                  SizedBox(height: 16),

                  Text(
                    'Operação concluída',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Relatório processado com sucesso.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      );

      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      Navigator.pop(context);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const VendorMainScreen(initialIndex: 3),
        ),
      );

      return;
    } catch (e, stackTrace) {
      debugPrint('ERRO FINALIZAR RELATÓRIO: $e');

      debugPrint(stackTrace.toString());

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao enviar relatório: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat("dd/MM/yyyy").format(DateTime.now());

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),

      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  ReportHeader(
                    onBack: () {
                      Navigator.pop(context);
                    },
                    isEditing: widget.reportId != null,
                  ),
                  Container(
                    margin: const EdgeInsets.all(16),

                    child: InkWell(
                      onTap: selectReportDate,

                      borderRadius: BorderRadius.circular(16),

                      child: Container(
                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(16),

                          border: Border.all(color: const Color(0xFFE5E7EB)),
                        ),

                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              color: Color(0xFF2563EB),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Text(
                                '${selectedDate.day.toString().padLeft(2, '0')}/'
                                '${selectedDate.month.toString().padLeft(2, '0')}/'
                                '${selectedDate.year}',
                              ),
                            ),

                            const Icon(Icons.edit_calendar),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),

                      children: [
                        ReportDateCard(date: today),

                        const SizedBox(height: 16),

                        const ReportRemainderCard(),

                        const SizedBox(height: 16),

                        ReportSearchField(
                          controller: searchController,

                          onChanged: filterProducts,
                        ),

                        const SizedBox(height: 16),

                        ReportCategoryTabs(
                          categories: categories,

                          counts: categoryCounts,

                          selectedCategory: selectedCategory,

                          onChanged: (value) {
                            setState(() {
                              selectedCategory = value;
                            });

                            filterProducts(searchController.text);
                          },
                        ),

                        const SizedBox(height: 20),

                        Text(
                          '${filteredProducts.length} produtos encontrados',

                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ...filteredProducts.map((product) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),

                            child: ReportProductTile(
                              product: product,
                              initialEntrada:
                                  reportProducts[product['id']]?['entrada'] ??
                                  0,

                              initialResto:
                                  reportProducts[product['id']]?['resto'] ?? 0,

                              initialLucro:
                                  (reportProducts[product['id']]?['lucro'] ?? 0)
                                      .toDouble(),
                              onChanged:
                                  ({
                                    required entrada,
                                    required resto,
                                    required saida,
                                    required lucro,
                                    required totalVendido,
                                  }) {
                                    updateProductData(
                                      productId: product['id'],

                                      entrada: entrada,

                                      resto: resto,

                                      saida: saida,

                                      lucro: lucro,

                                      totalVendido: totalVendido,
                                    );
                                  },
                            ),
                          );
                        }),

                        const SizedBox(height: 20),

                        ReportCashSection(
                          initialDinheiroMao: dinheiroMao,
                          initialFechoTpa: fechoTpa,
                          onChanged:
                              ({
                                required dinheiroMao,
                                required fechoTpa,
                                required totalCaixa,
                              }) {
                                setState(() {
                                  this.dinheiroMao = dinheiroMao;

                                  this.fechoTpa = fechoTpa;

                                  this.totalCaixa = totalCaixa;
                                });
                              },
                        ),

                        const SizedBox(height: 20),

                        ReportObservationsSection(
                          initialObservations: observations,

                          onChanged: (items) {
                            observations = items;
                          },
                        ),
                        const SizedBox(height: 20),

                        ReportReceiptsSection(
                          initialReceipts: receipts,
                          onChanged: (items) {
                            debugPrint('RECEIPTS CALLBACK => ${items.length}');

                            receipts = items;
                          },
                        ),
                        const SizedBox(height: 20),

                        ReportTotalCard(
                          totalVendas: totalVendas,

                          totalLucro: totalLucro,

                          totalCaixa: totalCaixa,
                        ),

                        const SizedBox(height: 24),

                        ReportFinishButton(
                          onSubmit: finalizeReport,

                          isEditing: widget.reportId != null,
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> loadReportForEdit() async {
    if (widget.reportId == null) {
      return;
    }

    final report = await _reportService.getReportById(widget.reportId!);

    if (report == null) {
      return;
    }

    final reportProductsData = await _reportService.getReportProducts(
      widget.reportId!,
    );

    final observationsData = await _reportService.getObservations(
      widget.reportId!,
    );

    final attachmentsData = await _reportService.getAttachments(
      widget.reportId!,
    );

    // LIMPAR DADOS ANTIGOS
    reportProducts.clear();
    receipts.clear();
    observations.clear();

    final loadedReceipts = attachmentsData
        .map((e) => e.caminhoFicheiro)
        .toSet() // evita duplicados
        .toList();

    final loadedObservations = observationsData.map((item) {
      return ReportObservationItem(
        categoria: _categoriaNome(item.categoriaId),
        descricao: item.descricao ?? '',
        valor: item.valor,
      );
    }).toList();
    reportProducts.clear();
    for (final item in reportProductsData) {
      reportProducts[item.productId] = {
        'entrada': item.entrada,
        'resto': item.resto,
        'saida': item.saida,
        'lucro': item.totalLucro,
        'totalVendido': item.totalVendido,
      };
    }

    if (!mounted) return;

    setState(() {
      reportId = report.id;

      selectedDate = DateTime.parse(report.dataRelatorio);

      totalVendas = report.totalVendas;
      totalLucro = report.totalLucro;

      totalCaixa = report.totalCaixa;
      dinheiroMao = report.dinheiroMao;
      fechoTpa = report.fechoTpa;

      receipts = loadedReceipts;

      observations = loadedObservations;
    });
  }
}
