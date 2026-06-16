import 'package:flutter/material.dart';
import '../../services/admin_reports_service.dart';

class AdminReportsFilters extends StatefulWidget {
  final DateTime? selectedDate;
  final int? selectedVendorId;
  final bool showAllDays;

  final Function(DateTime?) onDateChanged;
  final Function(int?) onVendorChanged;
  final Function(bool) onShowAllDaysChanged;

  const AdminReportsFilters({
    super.key,
    required this.selectedDate,
    required this.selectedVendorId,
    required this.showAllDays,
    required this.onDateChanged,
    required this.onVendorChanged,
    required this.onShowAllDaysChanged,
  });

  @override
  State<AdminReportsFilters> createState() => _AdminReportsFiltersState();
}

class _AdminReportsFiltersState extends State<AdminReportsFilters> {
  final AdminReportsService _service = AdminReportsService();

  List<AdminVendorFilterItem> vendors = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadVendors();
  }

  Future<void> _loadVendors() async {
    vendors = await _service.getVendors();

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  String _formatDate(DateTime? date) {
    if (date == null) {
      return 'Selecionar';
    }

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildDateField()),

              const SizedBox(width: 12),

              Expanded(child: _buildVendorField()),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Checkbox(
                value: widget.showAllDays,

                activeColor: const Color(0xFF2563EB),

                onChanged: (value) {
                  widget.onShowAllDaysChanged(value ?? false);
                },
              ),

              const Expanded(
                child: Text(
                  'Mostrar todos os dias',

                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateField() {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,

          initialDate: widget.selectedDate ?? DateTime.now(),

          firstDate: DateTime(2024),

          lastDate: DateTime(2100),
        );

        if (date != null) {
          widget.onDateChanged(date);
        }
      },

      borderRadius: BorderRadius.circular(14),

      child: Container(
        height: 54,

        padding: const EdgeInsets.symmetric(horizontal: 14),

        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),

          borderRadius: BorderRadius.circular(14),
        ),

        child: Row(
          children: [
            const Icon(Icons.calendar_month_outlined, color: Color(0xFF2563EB)),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                _formatDate(widget.selectedDate),

                overflow: TextOverflow.ellipsis,

                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVendorField() {
    return Container(
      height: 54,

      padding: const EdgeInsets.symmetric(horizontal: 14),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),

        borderRadius: BorderRadius.circular(14),
      ),

      child: DropdownButtonHideUnderline(
        child: DropdownButton<int?>(
          isExpanded: true,

          value: widget.selectedVendorId,

          hint: const Text('Vendedor'),

          items: [
            const DropdownMenuItem(value: null, child: Text('Todos')),

            ...vendors.map(
              (vendor) =>
                  DropdownMenuItem(value: vendor.id, child: Text(vendor.nome)),
            ),
          ],

          onChanged: (value) {
            widget.onVendorChanged(value);
          },
        ),
      ),
    );
  }
}
