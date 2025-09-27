import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ticket_ilumel_1/main.dart';
import 'package:ticket_ilumel_1/vistas/ticket.dart';

class Support extends StatelessWidget {
  const Support({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController subjectController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

  final String setAsunto = AppData.asunto;
  subjectController.text = setAsunto;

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
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              Text(
                "Soporte Técnico",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              inputNombre(nameController),
              SizedBox(height: 16),
              
              inputCorreo(emailController),
              SizedBox(height: 16),

              inputAsunto(subjectController),
              SizedBox(height: 16),

              inputDescripcion(descriptionController),
              SizedBox(height: 24),

              ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    try {
                      await FirebaseFirestore.instance.collection('Registro-Tickets').add({
                        'Nombre': nameController.text,
                        'Correo': emailController.text,
                        'Asunto': subjectController.text,
                        'Descripcion': descriptionController.text,
                        'Status': 'Pendiente',
                        'Fecha': Timestamp.now(),
                      });

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('✅ Ticket enviado')),
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TicketView(
                              ticketData: {
                                "titulo": "Reporte de Problema",
                                "usuario": nameController.text,
                                "correo": emailController.text,
                                "descripcion": descriptionController.text,
                                "asunto": subjectController.text,
                                "fecha": DateTime.now().toString().substring(0, 16),
                                "estado": "Pendiente"
                              },
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('❌ Error: $e')),
                        );
                      }
                    }
                  }
                },
                child: Text('Enviar Ticket'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container inputNombre(TextEditingController nameController) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey), // Colores de los bordes de la caja de texto
        borderRadius: BorderRadius.circular(5), // Forma de los bordes de la caja de texto
      ),
      child: TextFormField(
        controller: nameController,
        style: TextStyle(color: Colors.white), // <-- Color del texto a escribir
        decoration: InputDecoration(
          labelText: 'Nombre completo', // Texto de la caja de texto
          //labelStyle: TextStyle(color: Colors.white),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14), // Separacion del texto del borde de la caja de texto
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor ingrese su nombre completo'; // Texto del mensaje de error
          }
          return null;
        },
      ),
    );
  }

  Container inputCorreo(TextEditingController emailController) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey), // Colores de los bordes de la caja de texto
        borderRadius: BorderRadius.circular(5), // Forma de los bordes de la caja de texto
      ),
      child: TextFormField(
        controller: emailController,
        style: TextStyle(color: Colors.white), // <-- Color del texto a escribir
        decoration: InputDecoration(
          labelText: 'Correo electrónico', // Texto de la caja de texto
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14), // Separacion del texto del borde de la caja de texto
        ),
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor ingrese su correo electrónico'; // Texto del mensaje de error
          }
          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
            return 'Ingrese un correo válido'; // Texto del mensaje de error
          }
          return null;
        },
      ),
    );
  }

  Container inputAsunto(TextEditingController subjectController) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey), // Colores de los bordes de la caja de texto
        borderRadius: BorderRadius.circular(5), // Forma de los bordes de la caja de texto
      ),
      child: TextFormField(
        controller: subjectController,
        style: TextStyle(color: Colors.white), // <-- Color del texto a escribir
        readOnly: true,
        decoration: InputDecoration(
          //labelText: 'Asunto', // Texto de la caja de texto
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14), // Separacion del texto del borde de la caja de texto
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor ingrese el asunto'; // Texto del mensaje de error
          }
          return null;
        },
      ),
    );
  }

  Container inputDescripcion (TextEditingController descriptionController) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey), // Colores de los bordes de la caja de texto
        borderRadius: BorderRadius.circular(5), // Forma de los bordes de la caja de texto
      ),
      child: TextFormField(
        controller: descriptionController,
        style: TextStyle(color: Colors.white), // <-- Color del texto a escribir
        decoration: InputDecoration(
          labelText: 'Descripción', // Texto de la caja de texto
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14), // Separacion del texto del borde de la caja de texto
        ),
        maxLines: 8,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor ingrese la descripción'; // Texto del mensaje de error
          }
          return null;
        },
      ),
    );
  }
}
