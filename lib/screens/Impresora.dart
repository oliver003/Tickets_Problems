import 'package:flutter/material.dart';
import'package:soporte_tecnico_app/screens/Soporte.dart';

class Impresora extends StatelessWidget {
  const Impresora({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(//Estructura o Esqueleto de la app
      appBar: AppBar(
        title: const Text('Posibles Soluciones'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ExpansionTile(
            title: const Text('No imprime'),
            children: const [
              ListTile(title: Text('-Revisar conexión USB o Wi-Fi')),
              ListTile(title: Text('-Verificar cola de impresión')),
              ListTile(title: Text('-Reiniciar la impresora')),
            ],
          ),
          ExpansionTile(
            title: const Text('Imprime borroso'),
            children: const [
              ListTile(title: Text('-Limpiar cabezales')),
              ListTile(title: Text('-Revisar nivel de tinta o tóner')),
              ListTile(title: Text('-Configurar calidad de impresión')),
            ],
          ),
          ExpansionTile(
            title: const Text('Imprime borroso'),
            children: const [
              ListTile(title: Text('-Limpiar cabezales')),
              ListTile(title: Text('-Revisar nivel de tinta o tóner')),
              ListTile(title: Text('-Configurar calidad de impresión')),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.support_agent), // Paquete de iconos de Flutter
                    label: Text('Contactar soporte técnico'), // Texto del boton
                    style: ElevatedButton.styleFrom(
                      // Aqui editas el estilo del boton
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Redirigiendo al soporte técnico...'), // Texto en cuanto le das click
                          duration: Duration(seconds: 2), // Duracion de la ventana desplegada
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Support()), // Pagina a la que se conecta el boton
                      );
                    },
            ),
          ),
            ]))
          ]
      ),
    );
  }
}
