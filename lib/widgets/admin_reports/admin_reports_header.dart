import 'package:flutter/material.dart';

class AdminReportsHeader extends StatelessWidget {
  const AdminReportsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.15),

                  borderRadius: BorderRadius.circular(14),
                ),

                child: const Icon(
                  Icons.description_outlined,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 14),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      'Relatórios',

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 24,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 4),

                    Text(
                      'Acompanhe e valide os relatórios dos vendedores',

                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /*Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.12),

              borderRadius: BorderRadius.circular(18),
            ),

            child: const Row(
              children: [
                Expanded(
                  child: _HeaderStat(title: 'Pendentes', value: '--'),
                ),

                Expanded(
                  child: _HeaderStat(title: 'Validados', value: '--'),
                ),

                Expanded(
                  child: _HeaderStat(title: 'Hoje', value: '--'),
                ),
              ],
            ),
          ),*/
        ],
      ),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  final String title;
  final String value;

  const _HeaderStat({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,

          style: const TextStyle(
            color: Colors.white,

            fontSize: 20,

            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,

          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
