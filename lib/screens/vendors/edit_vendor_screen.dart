import 'package:flutter/material.dart';

import '../../services/auth_service.dart';

class CreateVendorScreen extends StatefulWidget {
  const CreateVendorScreen({super.key});

  @override
  State<CreateVendorScreen> createState() => _CreateVendorScreenState();
}

class _CreateVendorScreenState extends State<CreateVendorScreen> {
  final nomeController = TextEditingController();

  final telefoneController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final AuthService _auth = AuthService();

  bool isLoading = false;

  Future<void> saveVendor() async {
    if (nomeController.text.trim().isEmpty) {
      showMessage('Nome obrigatório');

      return;
    }

    if (emailController.text.trim().isEmpty) {
      showMessage('Email obrigatório');

      return;
    }

    if (passwordController.text.isEmpty) {
      showMessage('Palavra-passe obrigatória');

      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      final admin = await _auth.getCurrentUser();

      if (admin == null) {
        throw Exception('Sessão inválida');
      }

      await _auth.createVendor(
        nome: nomeController.text.trim(),

        telefone: telefoneController.text.trim(),

        email: emailController.text.trim(),

        password: passwordController.text,

        gestorId: admin['id'],
      );

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      showMessage(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    nomeController.dispose();

    telefoneController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Vendedor')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nomeController,

              decoration: const InputDecoration(labelText: 'Nome'),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: telefoneController,

              decoration: const InputDecoration(labelText: 'Telefone'),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,

              decoration: const InputDecoration(labelText: 'Email'),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: passwordController,

              obscureText: true,

              decoration: const InputDecoration(labelText: 'Palavra-passe'),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              height: 55,

              child: ElevatedButton(
                onPressed: isLoading ? null : saveVendor,

                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Guardar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
