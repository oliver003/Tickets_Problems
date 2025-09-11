import 'package:flutter/material.dart';
import 'package:ticket_ilumel_1/main.dart';

// ignore: camel_case_types
class categoria_pantalla extends StatelessWidget {
  const categoria_pantalla({super.key});

  @override
  Widget build(BuildContext context) {
    String categoriaSeleccionada = '';
    int contadorErrores = 0;

    // Mapa para asociar value -> texto mostrado en el child
    final Map<String, String> categorias = {
      '/Impresora': 'Impresora',
      '/Cpu': 'CPU',
      '/Celulares': 'Celulares',
      '/Ups': 'UPS',
      '/Soporte': 'Otros',
    };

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
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          children: [
            const Text(
              'Selecciona la categoría de tu problema',
              style: TextStyle(fontSize: 24.0),
            ),
            const SizedBox(height: 20.0),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Seleccione una categoría',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: '/Impresora',
                  child: Text('Impresora'),
                ),
                DropdownMenuItem(
                  value: '/Cpu',
                  child: Text('CPU'),
                ),
                DropdownMenuItem(
                  value: '/Celulares',
                  child: Text('Celulares'),
                ),
                DropdownMenuItem(
                  value: '/Ups',
                  child: Text('UPS'),
                ),
                DropdownMenuItem(
                  value: '/Soporte',
                  child: Text('Otros'),
                ),
              ],
              onChanged: (value) {
                categoriaSeleccionada = value.toString();
                AppData.asunto = categorias[value]!; // recogida del texto del child
              },
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                if (categoriaSeleccionada.isNotEmpty) {
                  Navigator.pushNamed(context, categoriaSeleccionada);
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
              child: const Text('Continuar'),
            ),
          ],
        ),
      ),
    );
  }
}
