import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: const Center (
        child: Text('Bienvenido a la página de inicio', style: TextStyle(fontSize: 40),),
      ),
    );
  }
}

