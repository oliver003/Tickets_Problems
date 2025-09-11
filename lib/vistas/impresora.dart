import 'package:flutter/material.dart';
import'package:ticket_ilumel_1/vistas/soporte.dart';

class Impresora extends StatelessWidget {
  const Impresora({super.key});

  final List<Map<String, String>> problemasImpresora = const [
  {
    'problema': 'No imprime',
    'solucion': '-Revisar conexión USB o Wi-Fi\n-Verificar cola de impresión\n-Reiniciar la impresora',
  },
  {
    'problema': 'Imprime borroso',
    'solucion': '-Limpiar cabezales\n-Revisar nivel de tinta o tóner\n-Configurar calidad de impresión',
  },
  // Agrega más problemas y soluciones aquí
  ];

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
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Problemas comunes con Impresoras',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          ...problemasImpresora.map((problema) {
            return Column(
              children: [
                ExpansionTile(
                  title: Text(
                    problema['problema']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        problema['solucion']!,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            );
          }),
          const SizedBox(height: 20),
          // Botón de soporte técnico
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.support_agent),
                    label: const Text('Contactar soporte técnico'),
                    style: ElevatedButton.styleFrom(),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Redirigiendo al soporte técnico...'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Support()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}