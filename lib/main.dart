import 'package:flutter/material.dart';

import 'package:ticket_ilumel_1/vistas/bienvenidos_screen.dart';
import 'package:ticket_ilumel_1/vistas/categoria.dart';
import 'package:ticket_ilumel_1/vistas/impresora.dart';
import 'package:ticket_ilumel_1/vistas/cpu.dart';
import 'package:ticket_ilumel_1/vistas/celulares.dart';
import 'package:ticket_ilumel_1/vistas/ups.dart';
import 'package:ticket_ilumel_1/vistas/soporte.dart';
import 'package:ticket_ilumel_1/vistas/ticket.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:ticket_ilumel_1/firebase_options.dart';

import 'package:ticket_ilumel_1/admin/administrador.dart';
import 'package:ticket_ilumel_1/admin/pin.dart';
class AppData {
  static String asunto = '';
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) { 
    return MaterialApp(
      title: 'Soporte Técnico',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/Categoria': (context) => const categoria_pantalla(),
        '/Impresora':(context)=> const Impresora(),
        '/Cpu':(context)=> const CPUSolutionsPage(),
        '/Celulares':(context)=> const Cellphone(),
        '/Ups':(context)=> const ups_screen(),
        '/Admin':(context)=> const AdminPanel(),
        '/Soporte':(context)=> const Support(),
        '/Ticket':(context)=> const Ticket(),
        '/PIN':(context)=> const PinAccessPage(),
      },
    );
  }
}


