import 'dart:math';

import 'package:flutter/material.dart';

import '../../services/auth_service.dart';

class CreateVendorDialog extends StatefulWidget {
  const CreateVendorDialog({super.key});

  @override
  State<CreateVendorDialog> createState() => _CreateVendorDialogState();
}

class _CreateVendorDialogState extends State<CreateVendorDialog> {
  final AuthService _auth = AuthService();

  final nomeController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool isLoading = false;

  String? errorMessage;

  @override
  void initState() {
    super.initState();

    passwordController.text = _generatePassword();
  }

  String _generatePassword() {
    final random = Random();

    return 'TV-${100000 + random.nextInt(899999)}';
  }

  Future<void> _saveVendor() async {
    setState(() {
      errorMessage = null;
    });

    if (nomeController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'Informe o nome do vendedor.';
      });

      return;
    }

    if (emailController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'Informe o email.';
      });

      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      final admin = await _auth.getCurrentUser();

      if (admin == null) {
        throw Exception('Sessão inválida.');
      }

      await _auth.createVendor(
        nome: nomeController.text.trim(),

        telefone: '',

        email: emailController.text.trim(),

        password: passwordController.text,

        gestorId: admin['id'],
      );

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),

      prefixIcon: Icon(icon, color: const Color(0xFF64748B)),

      filled: true,

      fillColor: const Color(0xFFF8FAFC),

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
      ),
    );
  }

  @override
  void dispose() {
    nomeController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Dialog(
      backgroundColor: Colors.transparent,

      insetPadding: const EdgeInsets.all(20),

      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),

        child: Container(
          width: screenWidth > 900 ? 700 : screenWidth * .92,

          padding: const EdgeInsets.all(28),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(22),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),

                blurRadius: 35,

                offset: const Offset(0, 12),
              ),
            ],
          ),

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Novo Vendedor',

                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,

                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      icon: const Icon(Icons.close, size: 24),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Nome Completo',

                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: nomeController,

                  decoration: _inputDecoration(
                    hint: 'Nome do vendedor',

                    icon: Icons.person_outline,
                  ),
                ),

                const SizedBox(height: 22),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Email',

                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: emailController,

                  decoration: _inputDecoration(
                    hint: 'email@exemplo.com',

                    icon: Icons.mail_outline,
                  ),
                ),

                const SizedBox(height: 22),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Palavra-passe Temporária',

                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: passwordController,

                        decoration: _inputDecoration(
                          hint: 'Senha temporária',

                          icon: Icons.lock_outline,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    SizedBox(
                      width: 120,
                      height: 58,

                      child: OutlinedButton(
                        onPressed: () {
                          passwordController.text = _generatePassword();

                          setState(() {});
                        },

                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        child: const Text('Gerar'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Partilhe esta palavra-passe com o vendedor para ele poder entrar.',

                    style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
                  ),
                ),

                if (errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 18),

                    child: Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.red.shade50,

                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Text(
                        errorMessage!,

                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 58),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: const Text('Cancelar'),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _saveVendor,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB),

                          minimumSize: const Size(0, 58),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,

                                child: CircularProgressIndicator(
                                  color: Colors.white,

                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Criar Vendedor',

                                style: TextStyle(
                                  color: Colors.white,

                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
