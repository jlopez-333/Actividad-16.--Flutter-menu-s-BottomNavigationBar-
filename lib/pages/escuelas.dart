import 'package:flutter/material.dart';

class Escuela extends StatelessWidget {
  const Escuela({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: const Center (
        child: Text('Bienvenido a la pagina de escuelas', style: TextStyle(fontSize: 40),),
      ),
    );
  }
}

