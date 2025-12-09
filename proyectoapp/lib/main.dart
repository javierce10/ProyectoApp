// main.dart

import 'package:flutter/material.dart';
import 'package:proyectoapp/pantallas/coffeeteclogin.dart';
// Asegúrate de que esta ruta de importación sea correcta,
// debe apuntar al archivo donde guardaste la clase CoffeeTecLoginScreen.

void main() {
  // El método runApp inicia la aplicación de Flutter.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      // 1. Configuración básica de la aplicación
      title: 'CoffeeTec App',
      theme: ThemeData(
        // Define aquí tu fuente principal, colores, etc.
        primarySwatch: Colors.blue, 
        useMaterial3: true,
      ),
      
      // 2. Ejecución de tu pantalla de inicio de sesión
      // La propiedad 'home' define el widget inicial que se mostrará.
      home: const CoffeeTecLoginScreen(), 
      
      // Si prefieres usar rutas nombradas, podrías hacerlo así:
      /*
      initialRoute: '/login',
      routes: {
        '/login': (context) => const CoffeeTecLoginScreen(),
        // Agrega otras rutas aquí (registro, dashboard, etc.)
      },
      */
    );
  }
}