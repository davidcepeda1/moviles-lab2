import 'package:flutter/material.dart';
import '../atoms/custom_text_field.dart';
import '../atoms/custom_button.dart';

/// **Molécula** — Fila de formulario para registrar un producto.
///
/// Combina los átomos [CustomTextField] y [CustomButton] para formar
/// una unidad funcional que captura nombre, precio y cantidad del producto.
class ProductFormRow extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController quantityController;
  final VoidCallback onAdd;
  final String? Function(String?)? validateName;
  final String? Function(String?)? validatePrice;
  final String? Function(String?)? validateQuantity;

  const ProductFormRow({
    super.key,
    required this.nameController,
    required this.priceController,
    required this.quantityController,
    required this.onAdd,
    this.validateName,
    this.validatePrice,
    this.validateQuantity,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Agregar Producto',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'Nombre del producto',
              hint: 'Ej. Laptop',
              controller: nameController,
              prefixIcon: Icons.inventory_2_outlined,
              validator: validateName,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    label: 'Precio (USD)',
                    hint: '0.00',
                    controller: priceController,
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    prefixIcon: Icons.attach_money,
                    validator: validatePrice,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomTextField(
                    label: 'Cantidad',
                    hint: '1',
                    controller: quantityController,
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.format_list_numbered,
                    validator: validateQuantity,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            CustomButton(
              label: 'Agregar',
              icon: Icons.add_circle_outline,
              onPressed: onAdd,
            ),
          ],
        ),
      ),
    );
  }
}