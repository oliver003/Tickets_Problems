import 'package:flutter/material.dart';

class Ticket extends StatelessWidget {
  const Ticket({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        cardTheme: const CardThemeData(
          color: Color(0xFF1E1E1E),
          margin: EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      ),
      home: const TicketView(
        ticketData: {
          "titulo": "Reporte de Problema",
          "usuario": "Keinel Feliz",
          "correo": "keinelfeliz@example.com",
          "asunto": "Error en la aplicación",
          "descripcion": "La aplicación se cierra inesperadamente al abrir el módulo de reportes.",
          "fecha": "27/09/2025",
          "estado": "Pendiente"
        },
      ),
    );
  }
}

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticketData;
  const TicketView({super.key, required this.ticketData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vista de Ticket"),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Icon(
                    Icons.confirmation_number_outlined,
                    color: Colors.blueAccent,
                    size: 60,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ticketData["titulo"] ?? '',
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text("Usuario: ${ticketData["usuario"] ?? ''}"),
                Text("Correo: ${ticketData["correo"] ?? ''}"),
                Text("Asunto: ${ticketData["asunto"] ?? ''}"),
                Text("Descripción: ${ticketData["descripcion"] ?? ''}"),
                Text("Fecha: ${ticketData["fecha"] ?? ''}"),
                Text(
                  "Estado: ${ticketData["estado"] ?? ''}",
                  style: const TextStyle(color: Colors.orangeAccent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



//ese fue el primer codigo que hice, el problema para mi fue añadir las variables de los datos en el codigo y tambien que intente añadirle una forma para descargarlo y retroceder y cuando intentaba añadirlo el codigo decía, "estoy cansado jefe" y me daba error, lo intente varias veces y seguía sin funcionar, tambien quise añadir una forma de que el la "vista" se vea tipo por encima y tampoco pude, literalmente me quede trancado con eso,