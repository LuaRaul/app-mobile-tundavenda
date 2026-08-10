import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/app_colors.dart';

import 'login_screen.dart';
import 'main/main_screen.dart';
import 'vendor_dashboard/vendor_main_screen.dart';
import '../services/api_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _auth = AuthService();

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await Future.delayed(const Duration(seconds: 2));

    final user = await _auth.getCurrentUser();

    if (!mounted) return;

    if (user == null) {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );

      return;
    }

    final tipo = user['tipo']?.toString().toLowerCase() ?? '';

    if (tipo == 'vendedor') {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const VendorMainScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              // LOGOTIPO TEMPORÁRIO
              Container(
                width: 120,
                height: 120,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),

                child: const Icon(
                  Icons.storefront_rounded,
                  size: 70,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'TundaVenda',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Controlo Inteligente de Vendas',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),

              const SizedBox(height: 40),

              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'A carregar...',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
