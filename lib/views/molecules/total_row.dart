import 'package:flutter/material.dart';
import '../atoms/price_label.dart';
import '../../models/sale_model.dart';

/// **Molécula** — Fila de resumen de totales.
///
/// Combina múltiples átomos [PriceLabel] para mostrar subtotal,
/// descuento, IVA y total de una venta de forma ordenada y clara.
class TotalRow extends StatelessWidget {
  final SaleModel sale;

  const TotalRow({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            PriceLabel(
                label: 'Subtotal bruto:', amount: sale.subtotalBruto),
            if (sale.aplicaDescuento) ...[
              PriceLabel(
                  label: 'Descuento (20 %):',
                  amount: sale.montoDescuento),
              PriceLabel(
                  label: 'Subtotal neto:', amount: sale.subtotalNeto),
            ],
            PriceLabel(label: 'IVA (15 %):', amount: sale.montoIva),
            const Divider(),
            PriceLabel(
                label: 'TOTAL:', amount: sale.total, highlight: true),
          ],
        ),
      ),
    );
  }
}