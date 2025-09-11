import 'package:flutter/material.dart';
import 'package:ticket_ilumel_1/vistas/Soporte.dart';

// ignore: camel_case_types
class ups_screen extends StatelessWidget {
  const ups_screen({super.key});

  final List<Map<String, String>> problemasUPS = const [
  {
    'problema': 'Batería desgastada o dañada',
    'solucion': '- Reemplazar la batería por una nueva compatible.\n- Realizar pruebas periódicas para monitorear su estado.\n- Evitar que se descargue completamente.',
  },
  {
    'problema': 'Apagones repentinos (sobrecarga)',
    'solucion': '- Desconectar equipos innecesarios.\n- Usar un UPS con mayor capacidad (más VA/W).\n- Distribuir la carga en más de un UPS.',
  },
  {
    'problema': 'Alarmas falsas',
    'solucion': '- Reiniciar el UPS para descartar errores temporales.\n- Verificar si la batería o la carga están causando lecturas erróneas.',
  },
  {
    'problema': 'Ruido eléctrico o picos de voltaje',
    'solucion': '- Activar la función de regulación automática de voltaje (AVR).\n- Limpiar el puerto de carga.\n- Probar otro enchufe.',
  },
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
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Problemas comunes con UPS',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          ...problemasUPS.map((problema) {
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
                        MaterialPageRoute(builder: (context) => const Support()),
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