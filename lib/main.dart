import 'package:flutter/material.dart';
import 'package:appmenuinferior/pages/home.dart';
import 'package:appmenuinferior/pages/finanzas.dart';
import 'package:appmenuinferior/pages/escuelas.dart';
import 'package:appmenuinferior/pages/trabajo.dart'; 

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaActual = 0;

  List<Widget> _paginas = const [
    Home(),
    Finanzas(),
    Escuela(),
    Trabajo(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Menú Inferior'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add), 
        ),
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
        // Dinámica para cargar las paginas 
        body: _paginas[_paginaActual],

        bottomNavigationBar: BottomNavigationBar(

          onTap: (index) {
            setState(() {
              _paginaActual = index;
            });
          },

          currentIndex: _paginaActual,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
              backgroundColor: Colors.green
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.business),
              label: 'Finanzas',
              backgroundColor: Colors.orange
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school),
              label: 'Escuela',
              backgroundColor: Colors.purple
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate),
              label: 'Trabajos',
              backgroundColor: Colors.pink
            ),
          ],
        ),
      ),
    );
  }
}