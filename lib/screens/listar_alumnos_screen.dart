import 'package:flutter/cupertino.dart';
import '../models/alumno.dart';

List<Alumno> alumnos = [];

class ListarAlumnosScreen extends StatelessWidget {
  const ListarAlumnosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Alumnos'),
        backgroundColor: CupertinoColors.systemGroupedBackground,
        border: const Border(),
        trailing: Text(
          '${alumnos.length} total',
          style: const TextStyle(
            fontSize: 14,
            color: CupertinoColors.secondaryLabel,
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            // BUSCADOR
            const CupertinoSearchTextField(
              placeholder: 'Buscar alumno...',
            ),

            const SizedBox(height: 20),

            // STAT CARD
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: CupertinoColors.systemIndigo,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total de alumnos',
                        style: TextStyle(
                          color: CupertinoColors.extraLightBackgroundGray,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${alumnos.length}',
                        style: const TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -1,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(
                    CupertinoIcons.group_solid,
                    color: CupertinoColors.white,
                    size: 40,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            if (alumnos.isEmpty) ...[
              const SizedBox(height: 60),
              const Center(
                child: Column(
                  children: [
                    Icon(CupertinoIcons.person_2,
                        size: 54, color: CupertinoColors.tertiaryLabel),
                    SizedBox(height: 14),
                    Text(
                      'Sin alumnos aún',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: CupertinoColors.secondaryLabel,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Ve a Registrar para agregar uno',
                      style: TextStyle(
                        fontSize: 14,
                        color: CupertinoColors.tertiaryLabel,
                      ),
                    ),
                  ],
                ),
              ),
            ] else ...[
              const Text(
                'LISTA',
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
                  children: List.generate(alumnos.length, (i) {
                    final a = alumnos[i];
                    final isLast = i == alumnos.length - 1;
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              // INICIAL
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: CupertinoColors.systemIndigo
                                      .withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    a.nombre.isNotEmpty
                                        ? a.nombre[0].toUpperCase()
                                        : '?',
                                    style: const TextStyle(
                                      color: CupertinoColors.systemIndigo,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${a.nombre} ${a.apellido}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: CupertinoColors.label,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      a.carrera,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: CupertinoColors.secondaryLabel,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        _badge('DNI ${a.dni}',
                                            CupertinoColors.systemBlue),
                                        const SizedBox(width: 6),
                                        _badge('${a.edad} años',
                                            CupertinoColors.systemOrange),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(CupertinoIcons.chevron_forward,
                                  size: 14,
                                  color: CupertinoColors.tertiaryLabel),
                            ],
                          ),
                        ),
                        if (!isLast)
                          Container(
                            height: 0.5,
                            margin: const EdgeInsets.only(left: 74),
                            color: CupertinoColors.separator,
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ],

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}