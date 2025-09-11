import 'dart:async';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  String _modo = "Comenzar"; // Texto inicial del botón
  Timer? _timer;
  int _contador = 0;

  void _onLongPressStart(LongPressStartDetails details) {
    int duracion = _modo == "Comenzar" ? 3 : 3; // 3s para activar admin, 3s para volver
    _contador = duracion;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _contador--;
      });

      if (_contador == 0) {
        timer.cancel();
        setState(() {
          _modo = _modo == "Comenzar" ? "Modo Administrador" : "Comenzar";
        });
      }
    });
  }

  void _onLongPressEnd(LongPressEndDetails details) {
    _timer?.cancel();
    setState(() {
      _contador = 0; // Reinicia contador visual
    });
  }

  void _onPressed() {
    if (_modo == "Comenzar") {
      Navigator.pushNamed(context, '/Categoria');
    } else if (_modo == "Modo Administrador") {
      Navigator.pushNamed(context, '/PIN');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 30),

              const FlutterLogo(size: 120),

              const Column(
                children: [
                  Text(
                    'Bienvenido a Soporte Técnico',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Te ayudamos a resolver tus problemas técnicos paso a paso.',
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onLongPressStart: _onLongPressStart,
                  onLongPressEnd: _onLongPressEnd,
                  child: ElevatedButton(
                    onPressed: _onPressed,
                    child: Text(
                      _contador > 0
                          ? "$_modo (${_contador}s)"
                          : _modo,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}