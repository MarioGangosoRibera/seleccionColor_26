import 'package:flutter/material.dart';

class PantallaSeleccion extends StatelessWidget {
  PantallaSeleccion({super.key});

  final List<Color> colores = [
    Colors.red,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.green,
    Colors.yellow
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Selecciona un color')),
      body: GridView.builder(
          padding: EdgeInsets.all(18),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
          itemCount: colores.length,
          itemBuilder: (context, index) {
            final color = colores[index];
            return GestureDetector(
              onTap: () {
                //Deevolver el color seleccionado a la pantalla inicio
                Navigator.pop(context, color);
              },
              child: Container(
                color: color,
              ),
            );
          }),
    );
  }
}
