import 'package:flutter/material.dart';
import 'views/pages/splash_screen.dart';
import 'views/pages/home_screen.dart';
import 'views/pages/sale_form_screen.dart';
import 'views/pages/invoice_screen.dart';
import 'views/pages/ejercicio41_screen.dart';
import 'views/pages/ejercicio42_screen.dart';
import 'views/pages/ejercicio43_screen.dart';
import 'views/pages/ejercicio48_screen.dart';

/// Punto de entrada de la aplicación.
///
/// Configura el enrutamiento nombrado (pushNamed) para todas las pantallas:
///   - [SplashScreen]       : pantalla de bienvenida
///   - [HomeScreen]         : menú principal
///   - [SaleFormScreen]     : Problema 1 — ventas con IVA y descuento
///   - [InvoiceScreen]      : Problema 1 — factura y sueldo vendedor
///   - [Ejercicio41Screen]  : Problema 2 — salario del profesor
///   - [Ejercicio42Screen]  : Problema 2 — el náufrago satisfecho
///   - [Ejercicio43Screen]  : Problema 2 — conteo de ceros/negativos/positivos
///   - [Ejercicio48Screen]  : Problema 2 — artículos en promoción
void main() => runApp(const VentasApp());

class VentasApp extends StatelessWidget {
  const VentasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 2 — Atomic Design & MVC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1A237E),
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/':             (_) => const SplashScreen(),
        '/home':         (_) => const HomeScreen(),
        '/sale':         (_) => const SaleFormScreen(),
        '/invoice':      (_) => const InvoiceScreen(),
        '/ejercicio41':  (_) => const Ejercicio41Screen(),
        '/ejercicio42':  (_) => const Ejercicio42Screen(),
        '/ejercicio43':  (_) => const Ejercicio43Screen(),
        '/ejercicio48':  (_) => const Ejercicio48Screen(),
      },
    );
  }
}