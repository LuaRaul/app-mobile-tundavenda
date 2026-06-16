import 'package:flutter/material.dart';

class ReportObservationItem {
  String categoria;
  String descricao;
  double valor;

  ReportObservationItem({
    required this.categoria,
    required this.descricao,
    required this.valor,
  });
}

class ReportObservationsSection extends StatefulWidget {
  final List<ReportObservationItem> initialObservations;
  final ValueChanged<List<ReportObservationItem>> onChanged;

  const ReportObservationsSection({
    super.key,
    required this.onChanged,
    this.initialObservations = const [],
  });
  @override
  State<ReportObservationsSection> createState() =>
      _ReportObservationsSectionState();
}

class _ReportObservationsSectionState extends State<ReportObservationsSection> {
  final List<ReportObservationItem> observations = [];

  final List<String> categories = [
    'Compra',
    'Produto Vendido',
    'TPA',
    'Combustível',
    'Alimentação',
    'Outros',
  ];

  void addObservation() {
    observations.add(
      ReportObservationItem(
        categoria: categories.first,
        descricao: '',
        valor: 0,
      ),
    );

    widget.onChanged(observations);

    setState(() {});
  }

  void removeObservation(int index) {
    observations.removeAt(index);

    widget.onChanged(observations);

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    observations.addAll(widget.initialObservations);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onChanged(observations);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,

                decoration: BoxDecoration(
                  color: const Color(0xFF8B5CF6).withOpacity(.12),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.note_alt_outlined,

                  color: Color(0xFF8B5CF6),
                ),
              ),

              const SizedBox(width: 12),

              const Text(
                'Observações',

                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ...List.generate(observations.length, (index) {
            final item = observations[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 16),

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),

                borderRadius: BorderRadius.circular(14),
              ),

              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: item.categoria,

                    decoration: InputDecoration(
                      labelText: 'Categoria',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    items: categories.map((category) {
                      return DropdownMenuItem(
                        value: category,

                        child: Text(category),
                      );
                    }).toList(),

                    onChanged: (value) {
                      item.categoria = value!;

                      widget.onChanged(observations);
                    },
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    initialValue: item.descricao,

                    decoration: InputDecoration(
                      labelText: 'Descrição',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onChanged: (value) {
                      item.descricao = value;

                      widget.onChanged(observations);
                    },
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    keyboardType: TextInputType.number,

                    initialValue: item.valor.toString(),

                    decoration: InputDecoration(
                      labelText: 'Valor (Kz)',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onChanged: (value) {
                      item.valor = double.tryParse(value) ?? 0;

                      widget.onChanged(observations);
                    },
                  ),

                  const SizedBox(height: 12),

                  Align(
                    alignment: Alignment.centerRight,

                    child: TextButton.icon(
                      onPressed: () {
                        removeObservation(index);
                      },

                      icon: const Icon(Icons.delete, color: Colors.red),

                      label: const Text(
                        'Remover',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          SizedBox(
            width: double.infinity,

            height: 52,

            child: OutlinedButton.icon(
              onPressed: addObservation,

              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),

              icon: const Icon(Icons.add),

              label: const Text('Adicionar Observação'),
            ),
          ),
        ],
      ),
    );
  }
}
