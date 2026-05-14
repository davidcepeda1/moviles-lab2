import 'package:flutter/material.dart';
import '../../models/sale_model.dart';
import '../../models/vendor_model.dart';
import '../organisms/invoice_table_organism.dart';

/// **Template** — Plantilla de pantalla de factura.
///
/// Define la estructura visual (scaffold, scroll, padding) de la pantalla
/// de factura, delegando el contenido a los organismos correspondientes.
/// En Atomic Design, los templates definen el layout sin datos reales.
class InvoiceTemplate extends StatelessWidget {
  final SaleModel sale;
  final VendorModel vendor;
  final double sueldoTotal;

  const InvoiceTemplate({
    super.key,
    required this.sale,
    required this.vendor,
    required this.sueldoTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Factura y Sueldo Vendedor'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.home_outlined),
            tooltip: 'Ir al inicio',
            onPressed: () =>
                Navigator.of(context).pushNamedAndRemoveUntil(
                    '/home', (route) => false),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: InvoiceTableOrganism(
          sale: sale,
          vendor: vendor,
          sueldoTotal: sueldoTotal,
        ),
      ),
    );
  }
}