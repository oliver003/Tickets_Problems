import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'dart:io';

//import 'package:ticket_ilumel_1/vistas/soporte.dart';

class Ticket extends StatelessWidget {
  const Ticket({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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
      home: TicketView(
        ticketData: {
          "titulo": "Reporte de Problema",
          "usuario": "N/A",
          "correo": "N/A",
          "asunto": "N/A",
          "descripcion": "N/A",
          "fecha": "N/A",
          "estado": "N/A"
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
      body: Center(
        child: Card(
          color: const Color(0xFF112240),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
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
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    ticketData["titulo"] ?? '',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Divider(height: 28, color: Colors.white24),
                Text("Usuario: ${ticketData["usuario"] ?? ''}",
                    style: const TextStyle(color: Colors.white, fontSize: 16)),
                Text("Correo: ${ticketData["correo"] ?? ''}",
                    style: const TextStyle(color: Colors.white, fontSize: 16)),
                Text("Asunto: ${ticketData["asunto"] ?? ''}",
                    style: const TextStyle(color: Colors.white, fontSize: 16)),
                Text("Descripción: ${ticketData["descripcion"] ?? ''}",
                    style: const TextStyle(color: Colors.white70, fontSize: 16)),
                Text("Fecha: ${ticketData["fecha"] ?? ''}",
                    style: const TextStyle(color: Colors.white54, fontSize: 15)),
                const SizedBox(height: 12),
                Text(
                  "Estado: ${ticketData["estado"] ?? ''}",
                  style: const TextStyle(
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      label: const Text("Volver", style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF233554),
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.download, color: Colors.white),
                      label: const Text("Descargar", style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final pdf = pw.Document();

                        pdf.addPage(
                          pw.Page(
                            build: (pw.Context context) => pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(ticketData["titulo"] ?? '', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                                pw.SizedBox(height: 16),
                                pw.Text("Usuario: ${ticketData["usuario"] ?? ''}"),
                                pw.Text("Correo: ${ticketData["correo"] ?? ''}"),
                                pw.Text("Asunto: ${ticketData["asunto"] ?? ''}"),
                                pw.Text("Descripción: ${ticketData["descripcion"] ?? ''}"),
                                pw.Text("Fecha: ${ticketData["fecha"] ?? ''}"),
                                pw.Text("Estado: ${ticketData["estado"] ?? ''}", style: pw.TextStyle(color: PdfColor.fromInt(0xFFFFA726))),
                              ],
                            ),
                          ),
                        );

                        final output = await getTemporaryDirectory();
                        final file = File("${output.path}/ticket.pdf");
                        await file.writeAsBytes(await pdf.save());

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('PDF generado. Abriendo...')),
                          );
                          await OpenFile.open(file.path);
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}