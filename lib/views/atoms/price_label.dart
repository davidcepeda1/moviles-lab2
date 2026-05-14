import 'package:flutter/material.dart';

/// **Átomo** — Etiqueta de precio con formato monetario.
///
/// Muestra un par [label]:[amount] con estilo tipográfico consistente.
class PriceLabel extends StatelessWidget {
  final String label;
  final double amount;
  final bool highlight;

  const PriceLabel({
    super.key,
    required this.label,
    required this.amount,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: highlight ? 15 : 13,
              fontWeight:
              highlight ? FontWeight.bold : FontWeight.normal,
              color: highlight
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: highlight ? 16 : 13,
              fontWeight:
              highlight ? FontWeight.bold : FontWeight.w500,
              color: highlight
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}