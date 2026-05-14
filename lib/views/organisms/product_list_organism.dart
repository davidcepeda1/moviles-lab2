import 'package:flutter/material.dart';
import '../../models/product_model.dart';

/// **Organismo** — Lista completa de productos de la venta.
///
/// Agrupa varias moléculas e items para representar la sección de
/// productos registrados, con opción de eliminar cada uno.
class ProductListOrganism extends StatelessWidget {
  final List<ProductModel> products;
  final void Function(int) onRemove;

  const ProductListOrganism({
    super.key,
    required this.products,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(
            'No hay productos agregados.\nIngrese al menos uno para calcular.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            'Productos registrados',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          separatorBuilder: (_, __) => const SizedBox(height: 6),
          itemBuilder: (context, index) {
            final p = products[index];
            return ListTile(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              tileColor:
              Theme.of(context).colorScheme.primaryContainer,
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(p.name,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                  'Precio: \$${p.price.toStringAsFixed(2)} | Cant: ${p.quantity}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '\$${p.subtotal.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.red),
                    onPressed: () => onRemove(index),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}