import 'package:flutter/material.dart';
import'package:ticket_ilumel_1/vistas/soporte.dart';
class Cellphone extends StatelessWidget {
  const Cellphone({super.key});

  final List<Map<String, String>> problemasCelulares = const [
  {
    'problema': 'El celular va lento',
    'solucion': '- Cerrar apps en segundo plano\n- Borrar caché\n- Reiniciar el celular',
  },
  {
    'problema': 'La batería se descarga rápido',
    'solucion': '- Bajar brillo de la pantalla\n- Cerrar apps que consumen mucha batería\n- Activar el modo ahorro de energía',
  },
  {
    'problema': 'No se conecta al Wi-Fi',
    'solucion': '- Activar y desactivar el Wi-Fi\n- Reiniciar el router o el celular\n- Olvidar la red y volver a conectarse',
  },
  {
    'problema': 'El celular no carga',
    'solucion': '- Verificar el cable y cargador\n- Limpiar el puerto de carga\n- Probar otro enchufe',
  },
  {
    'problema': 'La pantalla no responde',
    'solucion': '- Reiniciar el dispositivo\n- Quitar el protector de pantalla\n- Limpiar la pantalla',
  },
  {
    'problema': 'Aplicaciones se cierran solas',
    'solucion': '- Actualizar la app\n- Borrar caché de la app\n- Reinstalar la app',
  },
  {
    'problema': 'No hay sonido',
    'solucion': '- Revisar si está en modo silencio\n- Subir el volumen\n- Reiniciar el celular',
  },
  {
    'problema': 'No se pueden recibir llamadas',
    'solucion': '- Verificar el modo avión\n- Revisar la señal\n- Reiniciar el celular',
  },
  {
    'problema': 'No se puede enviar mensajes por WhatsApp',
    'solucion': '- Verificar conexión a Internet\n- Actualizar WhatsApp\n- Reiniciar el teléfono',
  },
  ];

  @override
  Widget build(BuildContext context) {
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
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Problemas comunes con Celulares',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          ...problemasCelulares.map((problema) {
            return Column(
              children: [
                ExpansionTile(
                  title: Text(
                    problema['problema']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        problema['solucion']!,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            );
          }),
          const SizedBox(height: 15),
          // Botón de soporte técnico
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.support_agent, color: Colors.white),
                    label: const Text(
                      'Contactar soporte técnico',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF233554),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 6,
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
                        MaterialPageRoute(builder: (context) => const Support()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}