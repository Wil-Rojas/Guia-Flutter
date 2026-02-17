import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Recetario Natural',
      debugShowCheckedModeBanner: false, // Elimina la marca de depuración
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Quicksand', // Si tienes la fuente instalada
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}