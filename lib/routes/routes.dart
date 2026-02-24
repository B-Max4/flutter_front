// lib/routes/routes.dart
import 'package:campo_deportivo/screens/screen_nuevocampo.dart';
import 'package:flutter/material.dart';
//import '../screens/home_screen.dart';
import '../screens/bienvenida.dart';
import '../screens/screen_campos.dart';

class AppRoutes {
  // Define las rutas como strings
  static const String listaProductos = '/listaProductos';
  static const String configuracion = '/configuracion';
  static const String home = '/homescreen';
  static const String bienvenida = '/WelcomeScreen';
  static const String campos = '/listaCampos';
  static const String nuevoCampo = '/nuevoCampo';

  // Método para obtener todas las rutas
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      //home: (context) => const HomeScreen(),
      bienvenida: (context) => const WelcomeScreen(),
      campos: (context) => ListaCamposScreen(),
      nuevoCampo: (context) => const NuevoCampoScreen(),
    };
  }
}
