import 'dart:async';
import 'package:flutter/material.dart';

const kBackgroundColor = Color(0xFF0A192F);
const kButtonColor = Color(0xFF233554);
const kButtonTextColor = Colors.white;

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
      backgroundColor: Color.fromARGB(255, 10, 25, 47),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 30),
              Image.asset(
                'assets/imagenes/Checkfix-logo-bg.png',
                width: 270,
                height: 270,
              ),
              const Column(
                children: [
                  Text(
                    'Bienvenido a Soporte Técnico',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Te ayudamos a resolver tus problemas técnicos paso a paso.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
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
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kButtonColor,
                      foregroundColor: kButtonTextColor,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 6,
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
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