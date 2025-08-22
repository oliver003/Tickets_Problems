import 'package:flutter/material.dart';
import 'Impresora.dart';

class Categoria_Pantalla extends StatelessWidget {
  const Categoria_Pantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categorías'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/Impresora');
                // Aquí irá la navegación a la pantalla de impresora
              },
              child: const Text('Impresora'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/Cpu'); // Aquí irá la navegación a la pantalla de CPU
              },
              child: const Text('CPU'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                
                Navigator.pushNamed(context, '/Celulares');// Aquí irá la navegación a la pantalla de celulares
              },
              child: const Text('Celulares'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/Ups');
                // Aquí irá la navegación a la pantalla de UPS
              },
              child: const Text('UPS'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: () {
                // Aquí irá la navegación al formulario
              },
              child: const Text('Formulario'),
            ),
          ],
        ),
      ),
    );
  }
}

