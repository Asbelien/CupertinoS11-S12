import 'package:flutter/cupertino.dart';

class PreguntasScreen extends StatelessWidget {
  const PreguntasScreen({super.key});

  static const _items = [
    {'q': '¿Cómo registrar alumnos?', 'a': 'Ingresa a Registrar alumno desde el menú principal.'},
    {'q': '¿Cómo listar alumnos?', 'a': 'Toca la opción Lista de alumnos en el menú.'},
    {'q': '¿Cómo cerrar sesión?', 'a': 'Toca Cerrar sesión al final del menú principal.'},
    {'q': '¿Qué datos se registran?', 'a': 'Nombre, apellido, edad, DNI y carrera.'},
    {'q': '¿Puedo registrar varios alumnos?', 'a': 'Sí, puedes agregar todos los que necesites.'},
    {'q': '¿La información se guarda?', 'a': 'Por ahora se guarda mientras la app esté abierta.'},
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Preguntas frecuentes'),
        backgroundColor: CupertinoColors.systemGroupedBackground,
        border: Border(),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 8),
            const Text(
              'AYUDA',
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
                children: List.generate(_items.length, (i) {
                  final isLast = i == _items.length - 1;
                  return Column(
                    children: [
                      _PreguntaItem(
                        pregunta: _items[i]['q']!,
                        respuesta: _items[i]['a']!,
                      ),
                      if (!isLast)
                        Container(
                          height: 0.5,
                          margin: const EdgeInsets.only(left: 52),
                          color: CupertinoColors.separator,
                        ),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _PreguntaItem extends StatefulWidget {
  final String pregunta;
  final String respuesta;

  const _PreguntaItem({required this.pregunta, required this.respuesta});

  @override
  State<_PreguntaItem> createState() => _PreguntaItemState();
}

class _PreguntaItemState extends State<_PreguntaItem> {
  bool _abierto = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () => setState(() => _abierto = !_abierto),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  CupertinoIcons.question_circle_fill,
                  color: CupertinoColors.systemOrange,
                  size: 20,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    widget.pregunta,
                    style: const TextStyle(
                      fontSize: 16,
                      color: CupertinoColors.label,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  _abierto
                      ? CupertinoIcons.chevron_up
                      : CupertinoIcons.chevron_down,
                  size: 14,
                  color: CupertinoColors.tertiaryLabel,
                ),
              ],
            ),
            if (_abierto) ...[
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 34),
                child: Text(
                  widget.respuesta,
                  style: const TextStyle(
                    fontSize: 14,
                    color: CupertinoColors.secondaryLabel,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}