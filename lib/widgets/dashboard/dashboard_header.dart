import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../screens/login_screen.dart';

class DashboardHeader extends StatefulWidget {
  const DashboardHeader({super.key});

  @override
  State<DashboardHeader> createState() => _DashboardHeaderState();
}

class _DashboardHeaderState extends State<DashboardHeader> {
  final AuthService _auth = AuthService();

  String nome = 'Utilizador';
  String tipo = 'Vendedor';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await _auth.getCurrentUser();

    if (user == null) return;

    final nomeCompleto = user['nome']?.toString() ?? '';

    final primeiroNome = nomeCompleto.trim().split(' ').first;

    if (!mounted) return;

    setState(() {
      nome = primeiroNome;

      tipo = user['tipo']?.toString().toLowerCase() == 'admin'
          ? 'Administrador'
          : 'Vendedor';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(20, 55, 20, 25),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: Row(
        children: [
          // Avatar
          Container(
            width: 48,
            height: 48,

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),

              borderRadius: BorderRadius.circular(14),
            ),

            child: const Icon(
              Icons.storefront_outlined,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          // Dados utilizador
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Olá, $nome 👋",

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(
                      Icons.radio_button_checked,
                      size: 10,
                      color: Colors.white70,
                    ),

                    const SizedBox(width: 6),

                    Text(
                      tipo,

                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Logout
          IconButton(
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Terminar sessão'),
                  content: const Text('Pretende realmente sair da aplicação?'),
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

              if (confirm != true) return;

              final auth = AuthService();

              await auth.logout();

              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },

            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
