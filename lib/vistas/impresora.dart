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
        padding: const EdgeInsets.all(16.0),
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Problemas comunes con Impresoras',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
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
          const SizedBox(height: 20),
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
        ],
      ),
    );
  }
}