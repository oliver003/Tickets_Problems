import 'package:flutter/material.dart';

// ignore: camel_case_types
class categoria_pantalla extends StatelessWidget {
  const categoria_pantalla({super.key});

  @override
  Widget build(BuildContext context) {
    String categoriaSeleccionada = '';
    int contadorErrores = 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Categorías'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          children: [
            const Text(
              'Categorías',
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
              ],
              onChanged: (value) {
                categoriaSeleccionada = value.toString();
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
