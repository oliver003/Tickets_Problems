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
      backgroundColor: Color.fromARGB(255, 10, 25, 47),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 10, 25, 47),
        centerTitle: true,
        toolbarHeight: 100,
        automaticallyImplyLeading: false, // <-- Esto elimina la flecha back
        title: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/');
          },
          child: SizedBox(
            height: 100, // Ajusta la altura del logo
            child: Image.asset(
              'assets/imagenes/Checkfix-logo-bg.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          children: [
            const Text(
              'Selecciona la categoría de tu problema',
              style: TextStyle(
                fontSize: 24.0,
                color: Colors.white,
                ),
            ),
            const SizedBox(height: 20.0),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Seleccione una categoría',
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              dropdownColor: Color.fromARGB(255, 10, 25, 47), // Fondo oscuro
              style: TextStyle(color: Colors.white), // <-- Color del texto seleccionado
              items: const [
                DropdownMenuItem(
                  value: '/Impresora',
                  child: Text('Impresora', style: TextStyle(color: Colors.white)),
                ),
                DropdownMenuItem(
                  value: '/Cpu',
                  child: Text('CPU', style: TextStyle(color: Colors.white)),
                ),
                DropdownMenuItem(
                  value: '/Celulares',
                  child: Text('Celulares', style: TextStyle(color: Colors.white)),
                ),
                DropdownMenuItem(
                  value: '/Ups',
                  child: Text('UPS', style: TextStyle(color: Colors.white)),
                ),
                DropdownMenuItem(
                  value: '/Soporte',
                  child: Text('Otros', style: TextStyle(color: Colors.white)),
                ),
              ],
              onChanged: (value) {
                categoriaSeleccionada = value.toString();
                AppData.asunto = categorias[value]!;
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
