import 'package:flutter/cupertino.dart';
import 'perfil_screen.dart';
import 'registro_alumno_screen.dart';
import 'listar_alumnos_screen.dart';
import 'preguntas_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final String nombreUsuario;

  const HomeScreen({super.key, required this.nombreUsuario});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Inicio'),
        backgroundColor: CupertinoColors.systemGroupedBackground,
        border: const Border(),
        trailing: GestureDetector(
          onTap: () => Navigator.push(context,
              CupertinoPageRoute(builder: (_) => PerfilScreen(nombre: nombreUsuario))),
          child: Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: CupertinoColors.systemIndigo,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              CupertinoIcons.person_fill,
              color: CupertinoColors.white,
              size: 18,
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            Text(
              'Hola, $nombreUsuario 👋',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: CupertinoColors.label,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Bienvenido al sistema de gestión',
              style: TextStyle(
                fontSize: 15,
                color: CupertinoColors.secondaryLabel,
              ),
            ),

            const SizedBox(height: 24),

            // BANNER
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.systemIndigo,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sistema de Alumnos',
                          style: TextStyle(
                            color: CupertinoColors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Registra y gestiona tus\nestudiantes fácilmente.',
                          style: TextStyle(
                            color: CupertinoColors.extraLightBackgroundGray,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    CupertinoIcons.book_fill,
                    color: CupertinoColors.white,
                    size: 52,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'ACCESOS RÁPIDOS',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.secondaryLabel,
                letterSpacing: 0.5,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              decoration: BoxDecoration(
                color: CupertinoColors.secondarySystemGroupedBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _menuItem(
                    context,
                    icon: CupertinoIcons.person_fill,
                    color: CupertinoColors.systemIndigo,
                    label: 'Perfil',
                    subtitle: 'Ver tu información',
                    dest: PerfilScreen(nombre: nombreUsuario),
                    isLast: false,
                  ),
                  _sep(),
                  _menuItem(
                    context,
                    icon: CupertinoIcons.pencil,
                    color: CupertinoColors.systemGreen,
                    label: 'Registrar alumno',
                    subtitle: 'Agregar nuevo estudiante',
                    dest: RegistroAlumnoScreen(),
                    isLast: false,
                  ),
                  _sep(),
                  _menuItem(
                    context,
                    icon: CupertinoIcons.group_solid,
                    color: CupertinoColors.systemBlue,
                    label: 'Lista de alumnos',
                    subtitle: 'Ver todos los estudiantes',
                    dest: ListarAlumnosScreen(),
                    isLast: false,
                  ),
                  _sep(),
                  _menuItem(
                    context,
                    icon: CupertinoIcons.question_circle_fill,
                    color: CupertinoColors.systemOrange,
                    label: 'Preguntas frecuentes',
                    subtitle: 'Ayuda y soporte',
                    dest: PreguntasScreen(),
                    isLast: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Container(
              decoration: BoxDecoration(
                color: CupertinoColors.secondarySystemGroupedBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: _menuItem(
                context,
                icon: CupertinoIcons.square_arrow_left,
                color: CupertinoColors.systemRed,
                label: 'Cerrar sesión',
                subtitle: 'Salir de la cuenta',
                dest: LoginScreen(),
                isLast: true,
                isDestructive: true,
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _sep() => Container(
        height: 0.5,
        margin: const EdgeInsets.only(left: 64),
        color: CupertinoColors.separator,
      );

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String label,
    required String subtitle,
    required Widget dest,
    required bool isLast,
    bool isDestructive = false,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () => Navigator.push(
          context, CupertinoPageRoute(builder: (_) => dest)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: CupertinoColors.white, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      color: isDestructive
                          ? CupertinoColors.systemRed
                          : CupertinoColors.label,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: CupertinoColors.secondaryLabel,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_forward,
              size: 14,
              color: CupertinoColors.tertiaryLabel,
            ),
          ],
        ),
      ),
    );
  }
}