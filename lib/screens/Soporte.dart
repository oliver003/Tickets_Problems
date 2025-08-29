import 'package:flutter/material.dart';
import 'package:soporte_tecnico_app/screens/Cpu.dart';

class Support extends StatelessWidget {
  const Support({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController subjectController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Soporte Técnico"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              inputNombre(nameController),
              SizedBox(height: 16),
              
              inputCorreo(emailController),
              SizedBox(height: 16),

              inputAsunto(subjectController),
              SizedBox(height: 16),

              inputDescripcion(descriptionController),
              SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    try {
                      await FirebaseFirestore.instance.collection('Registro-Tickets').add({
                        'Nombre': nameController.text,
                        'Correo': emailController.text,
                        'Asunto': subjectController.text,
                        'Descripcion': descriptionController.text,
                        'Status': 'Abierto',
                        'Fecha': Timestamp.now(),
                      });

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('✅ Ticket enviado')),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('❌ Error: $e')),
                        );
                      }
                    }
                    // Aquí puedes manejar el envío del ticket
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ticket enviado')),
                    );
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
        decoration: InputDecoration(
          labelText: 'Nombre completo', // Texto de la caja de texto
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
        decoration: InputDecoration(
          labelText: 'Asunto', // Texto de la caja de texto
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
        decoration: InputDecoration(
          labelText: 'Descripción', // Texto de la caja de texto
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14), // Separacion del texto del borde de la caja de texto
        ),
        maxLines: 4,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor ingrese la descripción'; // Texto del mensaje de error
          }
          return null;
        }),
      );
    }
}