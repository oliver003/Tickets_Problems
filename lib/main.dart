import 'package:flutter/material.dart';
import 'package:soporte_tecnico_app/screens/Bienvenidos_Screen.dart';
import 'package:soporte_tecnico_app/screens/Categoria.dart';
import 'package:soporte_tecnico_app/screens/Impresora.dart';
import 'package:soporte_tecnico_app/screens/Cpu.dart';
import 'package:soporte_tecnico_app/Administrador/Administrador.dart';
import 'package:soporte_tecnico_app/screens/PrinterProblem.dart';
import 'package:soporte_tecnico_app/screens/Ups.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // generado por flutterfire CLI




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  title: 'Soporte Técnico',
  debugShowCheckedModeBanner: false,
  initialRoute: '/',
  routes: {
    '/': (context) => const WelcomeScreen(),
    '/Categoria': (context) => const Categoria_Pantalla(),
    '/Impresora':(context)=> const Impresora(),
     '/Cpu':(context)=> const CPUSolutionsPage(),
     '/Celulares':(context)=> const PrinterProblemsScreen(),
     '/Ups':(context)=> const Ups_Screen(),
  },
);
  }
} 