import 'package:flutter/material.dart';
import '../../models/sale_model.dart';
import '../../models/vendor_model.dart';
import '../templates/invoice_template.dart';

/// **Página** — Pantalla de factura y sueldo del vendedor.
///
/// Recibe los argumentos de la ruta (sale, vendor, sueldoTotal)
/// y los pasa al template [InvoiceTemplate] para su presentación.
///
/// La navegación de regreso se hace con [Navigator.pop] (navegación pop).
///
/// Pertenece a la capa View de la arquitectura MVC.
class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Extrae los argumentos pasados por Navigator.pushNamed.
    final args =
    ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final sale = args['sale'] as SaleModel;
    final vendor = args['vendor'] as VendorModel;
    final sueldoTotal = args['sueldoTotal'] as double;

    return InvoiceTemplate(
      sale: sale,
      vendor: vendor,
      sueldoTotal: sueldoTotal,
    );
  }
}