import 'package:flutter/material.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Panel de Administrador")),
      body: Center(child: Text("¡Bienvenido al panel de administrador!")),
    );
  }
}