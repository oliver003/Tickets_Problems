import 'package:flutter/material.dart';
import 'package:ticket_ilumel_1/main.dart';

// ignore: camel_case_types
class categoria_pantalla extends StatefulWidget {
  const categoria_pantalla({super.key});

  @override
  State<categoria_pantalla> createState() => _CategoriaPantallaState();
}

class _CategoriaPantallaState extends State<categoria_pantalla> {
  String? categoriaSeleccionada;
  int contadorErrores = 0;

  final Map<String, String> categorias = {
    '/Impresora': 'Impresora',
    '/Cpu': 'CPU',
    '/Celulares': 'Celulares',
    '/Ups': 'UPS',
    '/Soporte': 'Otros',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 10, 25, 47),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 10, 25, 47),
        centerTitle: true,
        toolbarHeight: 100,
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/');
          },
          child: SizedBox(
            height: 100,
            child: Image.asset(
              'assets/imagenes/Checkfix-logo-bg.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Selecciona la categoría de tu problema',
              style: TextStyle(
                fontSize: 22.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32.0),
            DropdownButtonFormField<String>(
              value: categoriaSeleccionada,
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF112240),
                labelText: 'Seleccione una Categoría',
                labelStyle: const TextStyle(color: Colors.white70),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              dropdownColor: Color.fromARGB(255, 10, 25, 47), // Fondo oscuro
            style: TextStyle(color: Colors.white),
              items: categorias.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value, style: const TextStyle(color: Colors.white)),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  categoriaSeleccionada = value;
                  AppData.asunto = categorias[value]!;
                });
              },
            ),
            const SizedBox(height: 40.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward, color: Colors.white),
                label: const Text(
                  'Continuar',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF233554),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  if (categoriaSeleccionada != null && categoriaSeleccionada!.isNotEmpty) {
                    Navigator.pushNamed(context, categoriaSeleccionada!);
                  } else {
                    if (contadorErrores < 3) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Seleccione una categoría'),
                        ),
                      );
                      contadorErrores++;
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
