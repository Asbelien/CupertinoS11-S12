import 'package:flutter/cupertino.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final usuarioController = TextEditingController();
    final passwordController = TextEditingController();

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 64),

              // ÍCONO APP
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: CupertinoColors.systemIndigo,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  CupertinoIcons.book_fill,
                  color: CupertinoColors.white,
                  size: 46,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Sistema Alumnos',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.label,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Gestión de Estudiantes',
                style: TextStyle(
                  fontSize: 15,
                  color: CupertinoColors.secondaryLabel,
                ),
              ),

              const SizedBox(height: 48),

              // CAMPOS agrupados estilo iOS Settings
              Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.secondarySystemGroupedBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _field(
                      controller: usuarioController,
                      placeholder: 'Usuario',
                      icon: CupertinoIcons.person_fill,
                      isLast: false,
                    ),
                    Container(height: 0.5, color: CupertinoColors.separator, margin: const EdgeInsets.only(left: 52)),
                    _field(
                      controller: passwordController,
                      placeholder: 'Contraseña',
                      icon: CupertinoIcons.lock_fill,
                      obscure: true,
                      isLast: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // BOTÓN
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: CupertinoColors.systemIndigo,
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      CupertinoPageRoute(
                        builder: (_) => HomeScreen(
                          nombreUsuario: usuarioController.text.isEmpty
                              ? 'Usuario'
                              : usuarioController.text,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Iniciar sesión',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                'TECSUP · Sistema de Gestión',
                style: TextStyle(
                  fontSize: 12,
                  color: CupertinoColors.tertiaryLabel,
                  letterSpacing: 0.3,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String placeholder,
    required IconData icon,
    bool obscure = false,
    required bool isLast,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Row(
        children: [
          Icon(icon, color: CupertinoColors.systemIndigo, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: CupertinoTextField(
              controller: controller,
              placeholder: placeholder,
              obscureText: obscure,
              decoration: null,
              padding: const EdgeInsets.symmetric(vertical: 14),
              style: const TextStyle(
                fontSize: 17,
                color: CupertinoColors.label,
              ),
              placeholderStyle: const TextStyle(
                fontSize: 17,
                color: CupertinoColors.placeholderText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}