import 'package:flutter/material.dart';
import 'package:soporte_tecnico_app/screens/Soporte.dart';

class Ups_Screen extends StatelessWidget {
  const Ups_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Problemas con los UPS ')),
      body: ListView(
        children: [
          const ExpansionTile(
            title: Text('Batería desgastada o dañada'),
            children: [
              ListTile(title: Text('- Reemplazar la batería por una nueva compatible.')),
              ListTile(title: Text('- Realizar pruebas periódicas para monitorear su estado.')),
              ListTile(title: Text('- Evitar que se descargue completamente.')),
            ],
          ),
          const ExpansionTile(
            title: Text('Apagones repentinos (sobrecarga)'),
            children: [
              ListTile(title: Text('- Desconectar equipos innecesarios.')),
              ListTile(title: Text('- Usar un UPS con mayor capacidad (más VA/W).')),
              ListTile(title: Text('- Distribuir la carga en más de un UPS.')),
            ],
          ),
          const ExpansionTile(
            title: Text("Alarmas falsas"),
            children: [
              ListTile(title: Text("- Reiniciar el UPS para descartar errores temporales.")),
              ListTile(title: Text("- Verificar si la batería o la carga están causando lecturas erróneas.")),
            ],
          ),
          const ExpansionTile(
            title: Text("Ruido eléctrico o picos de voltaje"),
            children: [
              ListTile(title: Text("- Activar la función de regulación automática de voltaje (AVR).")),
              ListTile(title: Text("- Limpiar el puerto de carga")),
              ListTile(title: Text("- Probar otro enchufe")),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.support_agent), // Paquete de iconos de Flutter
                    label: const Text('Contactar soporte técnico'), // Texto del botón
                    style: ElevatedButton.styleFrom(
                        // Aquí editas el estilo del botón
                        ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Redirigiendo al soporte técnico...'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Support(),
                        ),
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