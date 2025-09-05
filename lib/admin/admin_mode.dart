import 'package:flutter/material.dart';
import 'package:ticket_ilumel_1/admin/pin.dart';
import 'package:ticket_ilumel_1/admin/administrador.dart';

class Admin extends StatelessWidget {
  const Admin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Tickets"),
        centerTitle: true,
      ),
      body: Center(
        child: GestureDetector(
          child: Text(
            "Admin Mode", // Texto del boton para acceder a las opciones de administrador
            style: TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
              fontSize: 20,
            ),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PinAccessPage(
                  onSuccess: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => AdminPanel(),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}