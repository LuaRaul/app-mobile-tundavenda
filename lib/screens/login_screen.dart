import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import '../services/auth_service.dart';
import 'main/main_screen.dart';
import 'vendor_dashboard/vendor_main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;
  bool obscurePassword = true;
  bool isLoading = false;

  final emailController = TextEditingController();
  final nameController = TextEditingController();

  final passwordController = TextEditingController();
  final _auth = AuthService();
  Future<void> _showAlert(
    String titulo,
    String mensagem, {
    bool success = false,
  }) async {
    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 250),

      pageBuilder: (_, __, ___) {
        return Center(
          child: Material(
            color: Colors.transparent,

            child: Container(
              width: 320,

              margin: const EdgeInsets.symmetric(horizontal: 24),

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(24),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.08),

                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Container(
                    width: 70,
                    height: 70,

                    decoration: BoxDecoration(
                      color: success
                          ? Colors.green.withOpacity(.1)
                          : Colors.red.withOpacity(.1),

                      shape: BoxShape.circle,
                    ),

                    child: Icon(
                      success
                          ? Icons.check_circle_rounded
                          : Icons.error_outline_rounded,

                      color: success ? Colors.green : Colors.red,

                      size: 40,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    titulo,

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    mensagem,

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.grey[600],
                      height: 1.4,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,

                    height: 50,

                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D5BFF),

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        'Entendi',

                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },

      transitionBuilder: (_, animation, __, child) {
        return Transform.scale(
          scale: Curves.easeOutBack.transform(animation.value),

          child: Opacity(opacity: animation.value, child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 145,
              width: double.infinity,

              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D5BFF), Color(0xFF3D82FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.15),

                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Icon(
                            Icons.assignment,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(width: 10),

                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "TundaVenda",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),

                            Text(
                              "Controlo de Vendas",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const SizedBox(height: 10),

                        // TABS
                        Container(
                          height: 50,

                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),

                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isLogin = true;
                                    });
                                  },

                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: isLogin
                                          ? Colors.white
                                          : Colors.transparent,

                                      borderRadius: BorderRadius.circular(10),
                                    ),

                                    child: Center(
                                      child: Text(
                                        "Entrar",

                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,

                                          color: isLogin
                                              ? Colors.black
                                              : Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isLogin = false;
                                    });
                                  },

                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: !isLogin
                                          ? Colors.white
                                          : Colors.transparent,

                                      borderRadius: BorderRadius.circular(10),
                                    ),

                                    child: Center(
                                      child: Text(
                                        "Registar",

                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,

                                          color: !isLogin
                                              ? Colors.black
                                              : Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        Text(
                          isLogin ? "Entrar na conta" : "Criar conta",

                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          isLogin
                              ? "Introduza os seus dados para aceder ao sistema"
                              : "Preencha os dados para criar a sua conta",

                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 30),

                        if (!isLogin)
                          buildInput(
                            "Nome",
                            Icons.person,
                            controller: nameController,
                          ),

                        if (!isLogin) const SizedBox(height: 15),

                        buildInput(
                          "Email",
                          Icons.email_outlined,
                          controller: emailController,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          "Palavra-passe",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 8),

                        TextField(
                          controller: passwordController,

                          obscureText: obscurePassword,

                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF1F5F9),

                            prefixIcon: const Icon(Icons.lock_outline),

                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  obscurePassword = !obscurePassword;
                                });
                              },

                              icon: Icon(
                                obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),

                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,

                          height: 55,

                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () async {
                                    if (isLogin) {
                                      if (emailController.text.trim().isEmpty) {
                                        _showAlert(
                                          'Validação',
                                          'Introduza o email.',
                                        );
                                        return;
                                      }

                                      if (passwordController.text.isEmpty) {
                                        _showAlert(
                                          'Validação',
                                          'Introduza a palavra-passe.',
                                        );
                                        return;
                                      }
                                    } else {
                                      if (nameController.text.trim().isEmpty) {
                                        _showAlert(
                                          'Validação',
                                          'Introduza o nome.',
                                        );
                                        return;
                                      }

                                      if (emailController.text.trim().isEmpty) {
                                        _showAlert(
                                          'Validação',
                                          'Introduza o email.',
                                        );
                                        return;
                                      }

                                      if (passwordController.text.isEmpty) {
                                        _showAlert(
                                          'Validação',
                                          'Introduza a palavra-passe.',
                                        );
                                        return;
                                      }
                                    }
                                    setState(() => isLoading = true);

                                    try {
                                      if (isLogin) {
                                        final result = await _auth.login(
                                          email: emailController.text.trim(),
                                          password: passwordController.text,
                                        );

                                        if (!mounted) return;

                                        if (result == null) {
                                          _showAlert(
                                            'Acesso negado',
                                            'Email ou palavra-passe inválidos.',
                                          );
                                        } else {
                                          if (result['tipo'] == 'vendedor') {
                                            Navigator.pushReplacement(
                                              context,

                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const VendorMainScreen(),
                                              ),
                                            );
                                          } else {
                                            Navigator.pushReplacement(
                                              context,

                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const MainScreen(),
                                              ),
                                            );
                                          }
                                        }
                                      } else {
                                        // Registo offline
                                        await _auth.register(
                                          nome: nameController.text.trim(),
                                          telefone: '',
                                          email: emailController.text.trim(),
                                          password: passwordController.text,
                                        );

                                        if (!mounted) return;

                                        _showAlert(
                                          'Sucesso',
                                          'Conta criada com sucesso.',
                                        );

                                        setState(() => isLogin = true);
                                      }
                                    } catch (e) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(content: Text(e.toString())),
                                      );
                                    } finally {
                                      setState(() => isLoading = false);
                                    }
                                  },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0D5BFF),

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),

                            child: isLoading
                                ? const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,

                                    children: [
                                      SizedBox(
                                        width: 18,
                                        height: 18,

                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),

                                      SizedBox(width: 12),

                                      Text(
                                        'Processando...',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  )
                                : Text(
                                    isLogin ? "Entrar →" : "Criar Conta",

                                    style: const TextStyle(
                                      color: Colors.white,

                                      fontWeight: FontWeight.bold,

                                      fontSize: 16,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        if (isLogin)
                          const Center(
                            child: Text(
                              "Esqueci a minha palavra-passe",

                              style: TextStyle(
                                color: Color(0xFF0D5BFF),

                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInput(
    String label,
    IconData icon, {
    TextEditingController? controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF1F5F9),

            prefixIcon: Icon(icon),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),

              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
