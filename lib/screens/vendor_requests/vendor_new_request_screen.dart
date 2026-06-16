import 'package:flutter/material.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_new_request_card.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_new_request_form.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_new_request_header.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_new_request_submit_button.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_new_request_summary.dart';

import '../../db/app_database.dart';
import '../../services/session_service.dart';
import '../../services/vendor_requests_service.dart';

class VendorNewRequestScreen extends StatefulWidget {
  const VendorNewRequestScreen({super.key});

  @override
  State<VendorNewRequestScreen> createState() => _VendorNewRequestScreenState();
}

class _VendorNewRequestScreenState extends State<VendorNewRequestScreen> {
  final VendorRequestsService _service = VendorRequestsService();

  final TextEditingController amountController = TextEditingController();

  final TextEditingController observationController = TextEditingController();

  bool loading = true;
  bool saving = false;

  int? vendorId;

  List<SolicitationType> types = [];

  List<SolicitationSubtype> subtypes = [];

  SolicitationType? selectedType;
  SolicitationSubtype? selectedSubtype;

  @override
  void initState() {
    super.initState();

    _loadData();
  }

  Future<void> _loadData() async {
    final id = await SessionService.getUserId();

    if (id == null) {
      Navigator.pop(context);
      return;
    }

    final allowedTypes = await _service.getAllowedTypes(id);

    if (!mounted) return;

    setState(() {
      vendorId = id;
      types = allowedTypes;
      loading = false;
    });
  }

  Future<void> _loadSubtypes() async {
    if (vendorId == null || selectedType == null) {
      return;
    }

    final result = await _service.getAllowedSubtypes(
      vendorId!,
      selectedType!.id,
    );

    if (!mounted) return;

    setState(() {
      subtypes = result;
      selectedSubtype = null;
    });
  }

  Future<void> _submit() async {
    if (selectedType == null) {
      _showError('Selecione o tipo');
      return;
    }

    if (selectedSubtype == null) {
      _showError('Selecione o subtipo');
      return;
    }

    if (amountController.text.trim().isEmpty) {
      _showError('Informe o valor');
      return;
    }

    final amount = double.tryParse(amountController.text.replaceAll(',', '.'));

    if (amount == null || amount <= 0) {
      _showError('Valor inválido');
      return;
    }

    setState(() {
      saving = true;
    });

    try {
      await _service.createRequest(
        vendorId: vendorId!,
        typeId: selectedType!.id,
        subtypeId: selectedSubtype!.id,
        amount: amount,
        observation: observationController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Solicitação enviada com sucesso'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      _showError('Erro ao enviar solicitação');
    }

    if (mounted) {
      setState(() {
        saving = false;
      });
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      bottomNavigationBar: VendorNewRequestSubmitButton(
        saving: saving,
        onSubmit: _submit,
      ),

      body: Column(
        children: [
          const VendorNewRequestHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 12, bottom: 24),

              child: Column(
                children: [
                  VendorNewRequestForm(
                    types: types,

                    subtypes: subtypes,

                    selectedType: selectedType,

                    selectedSubtype: selectedSubtype,

                    amountController: amountController,

                    observationController: observationController,

                    onTypeChanged: (SolicitationType? value) async {
                      setState(() {
                        selectedType = value;
                      });

                      await _loadSubtypes();
                    },

                    onSubtypeChanged: (SolicitationSubtype? value) {
                      setState(() {
                        selectedSubtype = value;
                      });
                    },
                  ),

                  AnimatedBuilder(
                    animation: amountController,

                    builder: (context, _) {
                      return VendorNewRequestSummary(
                        selectedType: selectedType,

                        selectedSubtype: selectedSubtype,

                        amount: amountController.text,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
