import 'package:flutter/cupertino.dart';
import '../models/alumno.dart';
import 'listar_alumnos_screen.dart';

class RegistroAlumnoScreen extends StatelessWidget {
  final nombreController = TextEditingController();
  final apellidoController = TextEditingController();
  final edadController = TextEditingController();
  final dniController = TextEditingController();
  final carreraController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("Registrar Alumno"),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [

              campo("Nombre", CupertinoIcons.person, nombreController),
              SizedBox(height: 18),
              campo("Apellido", CupertinoIcons.creditcard, apellidoController),
              SizedBox(height: 18),
              campo("Edad", CupertinoIcons.gift, edadController,
                  keyboardType: TextInputType.number),
              SizedBox(height: 18),
              campo("DNI", CupertinoIcons.doc_text, dniController,
                  keyboardType: TextInputType.number),
              SizedBox(height: 18),
              campo("Carrera", CupertinoIcons.book, carreraController),
              SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: Color(0xFF6366F1),
                  borderRadius: BorderRadius.circular(18),
                  onPressed: () {
                    alumnos.add(
                      Alumno(
                        nombre: nombreController.text,
                        apellido: apellidoController.text,
                        edad: edadController.text,
                        dni: dniController.text,
                        carrera: carreraController.text,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Guardar Alumno",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: CupertinoColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget campo(
    String texto,
    IconData icono,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return CupertinoTextField(
      controller: controller,
      placeholder: texto,
      keyboardType: keyboardType,
      prefix: Padding(
        padding: EdgeInsets.only(left: 12),
        child: Icon(icono, color: CupertinoColors.systemGrey),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}