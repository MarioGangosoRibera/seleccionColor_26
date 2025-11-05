import 'package:flutter/material.dart';

class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  Color _colorSeleccionado = Colors.grey; //Color inicial

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pantalla inicio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              color: _colorSeleccionado,
              child: Center(
                child: Text('Color seleccionado'),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
                onPressed: () async {
                  //Ir a la poantalla de seleccion y esperamos el color
                  final color =
                      await Navigator.pushNamed(context, '/seleccion');

                  if (color != null && color is Color) {
                    setState(() {
                      _colorSeleccionado = color;
                    });
                  }
                },
                child: Text('Seleccionar color'))
          ],
        ),
      ),
    );
  }
}
