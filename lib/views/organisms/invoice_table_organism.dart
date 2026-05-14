import 'package:flutter/material.dart';
import '../../models/sale_model.dart';
import '../../models/vendor_model.dart';
import '../molecules/total_row.dart';
import '../atoms/price_label.dart';

/// **Organismo** — Tabla completa de la factura con resumen del vendedor.
///
/// Integra la tabla de productos, el resumen de totales ([TotalRow])
/// y los datos del sueldo del vendedor en una sección cohesiva.
class InvoiceTableOrganism extends StatelessWidget {
  final SaleModel sale;
  final VendorModel vendor;
  final double sueldoTotal;

  const InvoiceTableOrganism({
    super.key,
    required this.sale,
    required this.vendor,
    required this.sueldoTotal,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Encabezado
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: const Text(
            'FACTURA DE VENTA',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              letterSpacing: 1.2,
            ),
          ),
        ),

        // Tabla de productos
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.outline),
            borderRadius:
            const BorderRadius.vertical(bottom: Radius.circular(12)),
          ),
          child: Column(
            children: [
              // Encabezado de columnas
              Container(
                color: theme.colorScheme.primaryContainer,
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                child: const Row(
                  children: [
                    Expanded(
                        flex: 4,
                        child: Text('Producto',
                            style:
                            TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(
                        flex: 2,
                        child: Text('P. Unit.',
                            textAlign: TextAlign.right,
                            style:
                            TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(
                        flex: 1,
                        child: Text('Cant.',
                            textAlign: TextAlign.right,
                            style:
                            TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(
                        flex: 2,
                        child: Text('Subtotal',
                            textAlign: TextAlign.right,
                            style:
                            TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
              ),

              // Filas de productos
              ...sale.products.map(
                    (p) => Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: Row(
                    children: [
                      Expanded(flex: 4, child: Text(p.name)),
                      Expanded(
                          flex: 2,
                          child: Text(
                              '\$${p.price.toStringAsFixed(2)}',
                              textAlign: TextAlign.right)),
                      Expanded(
                          flex: 1,
                          child: Text('${p.quantity}',
                              textAlign: TextAlign.right)),
                      Expanded(
                          flex: 2,
                          child: Text(
                              '\$${p.subtotal.toStringAsFixed(2)}',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600))),
                    ],
                  ),
                ),
              ),

              const Divider(thickness: 1),

              // Totales
              Padding(
                padding: const EdgeInsets.all(12),
                child: TotalRow(sale: sale),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Sueldo del vendedor
        Card(
          elevation: 3,
          color: theme.colorScheme.secondaryContainer,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Resumen del Vendedor',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text('Nombre: ${vendor.name}'),
                const SizedBox(height: 6),
                PriceLabel(
                    label: 'Salario base:', amount: vendor.baseSalary),
                PriceLabel(
                    label: 'Comisión (5 %):',
                    amount: sale.comisionVendedor),
                const Divider(),
                PriceLabel(
                    label: 'Sueldo total a ganar:',
                    amount: sueldoTotal,
                    highlight: true),
              ],
            ),
          ),
        ),
      ],
    );
  }
}