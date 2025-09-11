import 'package:flutter/material.dart';
import 'package:ticket_ilumel_1/admin/administrador.dart';

class PinAccessPage extends StatefulWidget {
  const PinAccessPage({super.key});

  @override
  State<PinAccessPage> createState() => _PinAccessPageState();
}

class _PinAccessPageState extends State<PinAccessPage> {
  final TextEditingController _pinController = TextEditingController();
  final String pin = "1234"; // El PIN de acceso
  String? _error;

  void _checkPin() {
    if (_pinController.text == pin) { // Verificador del PIN
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AdminPanel()),
      );
    } else {
      setState(() {
        _error = "PIN incorrecto"; // Texto del PIN incorrecto
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
            appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Logo presionado 👋'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: const FlutterLogo(size: 40), // 👈 logo por defecto de Flutter
        ),
      ), // Texto de titulo y color de fondo
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Crea un borde para los elementos de la pantalla hacia todos los lados
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Alineamiento
          children: [
            Text("Ingrese el PIN de acceso", style: TextStyle(fontSize: 18)), // Diseño y texto 
            SizedBox(height: 20), // Separacion del texto de arriba
            TextField(
              controller: _pinController,
              keyboardType: TextInputType.number,
              obscureText: true, // Si quieres el texto oculto
              maxLength: 4, // Tamaño maximo que puedes escribir en la caja de texto
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "PIN", // Texto default de la caja de texto
                errorText: _error,
              ),
            ),
            SizedBox(height: 20), // Separacion de la caja de texto del PIN
            ElevatedButton(
              onPressed: _checkPin, // Funcion para checkear el PIN
              child: Text("Acceder"), // Texto del boton 
            ),
          ],
        ),
      ),
    );
  }
}