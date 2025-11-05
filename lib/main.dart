import 'package:flutter/material.dart';
import 'package:seleccioncolor_26/pantalla_inicio.dart';
import 'package:seleccioncolor_26/pantalla_seleccion.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => PantallaInicio(),
        '/seleccion': (context) => PantallaSeleccion()
      },
      initialRoute: '/',
    );
  }
}
