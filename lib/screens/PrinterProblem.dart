import 'package:flutter/material.dart';
import'package:soporte_tecnico_app/screens/Soporte.dart';
class PrinterProblemsScreen extends StatelessWidget {
  const PrinterProblemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Problemas con los celures')),
      body: ListView(
        children: [
          const ExpansionTile(
            title: Text('el celular va lento'),
            children: [
              ListTile(title: Text('- Cerrar apps en segundo plano')),
              ListTile(title: Text('- Borrar caché')),
              ListTile(title: Text('- Reiniciar el celular')),
            ],
          ),
          const ExpansionTile(
            title: Text('La batería se descarga rápido'),
            children: [
              ListTile(title: Text('- Bajar brillo de la pantalla')),
              ListTile(title: Text('- Cerrar apps que consumen mucha batería')),
              ListTile(title: Text('- Activar el modo ahorro de energía')),
            ],

          ),
          const ExpansionTile(
            title: Text("No se conecta al Wi-Fi"),
            children: [
                ListTile(title: Text("- Activar y desactivar el Wi-Fi"),),
                ListTile(title: Text("- Reiniciar el router o el celular"),),
                ListTile(title: Text("- Olvidar la red y volver a conectarse"),)
            ],

          ),
          const ExpansionTile(
            title: Text("El celular no carga"),
            children: [
                ListTile(title: Text("- Verificar el cable y cargador"),),
                ListTile(title: Text("- Limpiar el puerto de carga"),),
                ListTile(title: Text("- Probar otro enchufe"),)
            ],

          ),
          const ExpansionTile(
            title: Text(" La pantalla no responde"),
            children: [
                ListTile(title: Text("- Reiniciar el dispositivo"),),
                ListTile(title: Text("- Quitar el protector de pantalla"),),
                ListTile(title: Text("- Limpiar la pantalla"),)
            ],

          ),
          const ExpansionTile(
            title: Text("Aplicaciones se cierran solas"),
            children: [
                ListTile(title: Text("- Actualizar la app"),),
                ListTile(title: Text("- Borrar caché de la app"),),
                ListTile(title: Text("- Reinstalar la app"),)
            ],

          ),
          const ExpansionTile(
            title: Text(" No hay sonido"),
            children: [
                ListTile(title: Text("- Revisar si está en modo silencio"),),
                ListTile(title: Text("- Subir el volumen"),),
                ListTile(title: Text("- Reiniciar el celular"),)
            ],

          ),
          const ExpansionTile(
            title: Text(" No se pueden recibir llamadas"),
            children: [
                ListTile(title: Text("- Verificar el modo avión"),),
                ListTile(title: Text("- Revisar la señal"),),
                ListTile(title: Text("- Reiniciar el celular"),)
            ],

          ),
          const ExpansionTile(
            title: Text(" No se puede enviar mensajes por WhatsApp"),
            children: [
                ListTile(title: Text("- Verificar conexión a Internet"),),
                ListTile(title: Text("- Actualizar WhatsApp"),),
                ListTile(title: Text("- Reiniciar el teléfono"),)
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
        ]),
      
      ),
    ]));
  }
}
