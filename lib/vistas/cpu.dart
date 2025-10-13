import 'package:flutter/material.dart';
import 'package:ticket_ilumel_1/vistas/soporte.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) { 
    return MaterialApp(
      title: 'Soluciones de Problemas de CPU', // titulo del apartado
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        useMaterial3: true,
      ),
    );
  }
}

class CPUSolutionsPage extends StatelessWidget {
  const CPUSolutionsPage({super.key});
  //Lista de las soluciones de los problemas, el objeto se llama ProblemasCPU para manipularlo todo junto en el diseño
  final List<Map<String, String>> problemasCPU = const [
    {
      'problema': 'Sobrecalentamiento',
      'solucion': 'Verifica que el ventilador funcione correctamente, limpia el polvo del disipador y asegúrate de tener buena ventilación en el gabinete.'
    },
    {
      'problema': 'Ruido extraño',
      'solucion': 'Podría ser el ventilador sucio o dañado. Revisa si hay cables rozando con las aspas o cambia el ventilador si es necesario.'
    },
    {
      'problema': 'Encendido intermitente o no enciende',
      'solucion': 'Comprueba la fuente de poder, el botón de encendido, y que la CPU esté correctamente conectada a la placa madre.'
    },
    {
      'problema': 'La PC se reinicia sola',
      'solucion': 'Puede ser un problema de temperatura, fuente de poder inestable o fallos de RAM. Revisa con herramientas de diagnóstico.'
    },
    {
      'problema': 'Lentitud en el rendimiento',
      'solucion': 'Asegúrate de que el CPU no esté siendo sobrecargado por procesos en segundo plano, virus o software mal optimizado.'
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
        padding: EdgeInsets.symmetric(vertical: 8), // Crea un borde para los elementos de la pantalla de manera vertical
        children: [
          // ✅ Título movido al body
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Problemas comunes con CPU',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          ...problemasCPU.map((problema) {
            return Column(
              children: [
                ExpansionTile(
                  title: Text(
                    problema['problema']!,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ), // Diseño de los titulos de la lista
                  ),
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16), // Crea un borde para los elementos de la pantalla hacia todos los lados
                      child: Text(
                        problema['solucion']!,
                        style: TextStyle(
                          color: Colors.white,
                        ), // Diseño de los subtitulos de la lista //
                      ),
                    ),
                  ],
                ),
                //Divider(
                  //thickness: 1,
                  //color: Colors.grey[300],
                  //height: 0,
                //),
                SizedBox(height: 8),
              ],
            );
          }),

         const SizedBox(height: 20), // distancia de la lista

          // boton de soporte tecnico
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


