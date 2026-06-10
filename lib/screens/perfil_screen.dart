import 'package:flutter/cupertino.dart';

class PerfilScreen extends StatelessWidget {
  final String nombre;

  const PerfilScreen({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi perfil'),
        backgroundColor: CupertinoColors.systemGroupedBackground,
        border: Border(),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            const SizedBox(height: 16),

            // AVATAR
            Center(
              child: Column(
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: const BoxDecoration(
                      color: CupertinoColors.systemIndigo,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        nombre.isNotEmpty ? nombre[0].toUpperCase() : 'U',
                        style: const TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    nombre.isEmpty ? 'Usuario' : nombre,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.label,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemIndigo.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Estudiante',
                      style: TextStyle(
                        fontSize: 13,
                        color: CupertinoColors.systemIndigo,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // SECCIÓN INFO
            const Text(
              'INFORMACIÓN DE CONTACTO',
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
                  _infoRow(
                    CupertinoIcons.mail_solid,
                    CupertinoColors.systemBlue,
                    'Correo',
                    '${nombre.toLowerCase()}@gmail.com',
                    false,
                  ),
                  Container(height: 0.5, color: CupertinoColors.separator, margin: const EdgeInsets.only(left: 52)),
                  _infoRow(
                    CupertinoIcons.phone_fill,
                    CupertinoColors.systemGreen,
                    'Teléfono',
                    '999 999 999',
                    false,
                  ),
                  Container(height: 0.5, color: CupertinoColors.separator, margin: const EdgeInsets.only(left: 52)),
                  _infoRow(
                    CupertinoIcons.building_2_fill,
                    CupertinoColors.systemOrange,
                    'Institución',
                    'TECSUP',
                    true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'PROGRAMA',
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
              child: _infoRow(
                CupertinoIcons.device_phone_portrait,
                CupertinoColors.systemIndigo,
                'Carrera',
                'Desarrollo de Software',
                true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, Color color, String label, String value, bool isLast) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 13, color: CupertinoColors.secondaryLabel)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 16, color: CupertinoColors.label)),
              ],
            ),
          ),
          const Icon(CupertinoIcons.chevron_forward,
              size: 14, color: CupertinoColors.tertiaryLabel),
        ],
      ),
    );
  }
}