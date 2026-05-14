import 'package:flutter/material.dart';
import '../../controllers/articulo_controller.dart';
import '../../models/articulo_model.dart';
import '../atoms/custom_button.dart';
import '../atoms/custom_text_field.dart';
import '../atoms/price_label.dart';

/// **Página** — Ejercicio 4.8: Artículos en promoción con descuento por tramos.
///
/// Reglas:
///   precio ≥ \$200 → descuento 15 %
///   \$100 ≤ precio < \$200 → descuento 12 %
///   precio < \$100 → descuento 10 %
///
/// Pertenece a la capa View de la arquitectura MVC.
class Ejercicio48Screen extends StatefulWidget {
  const Ejercicio48Screen({super.key});

  @override
  State<Ejercicio48Screen> createState() => _Ejercicio48ScreenState();
}

class _Ejercicio48ScreenState extends State<Ejercicio48Screen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final _controller = ArticuloController();
  CompraArticulosModel? _resultado;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _precioCtrl.dispose();
    super.dispose();
  }

  void _agregar() {
    if (!_formKey.currentState!.validate()) return;
    final articulo = ArticuloModel(
      nombre: _nombreCtrl.text.trim(),
      precio: double.parse(_precioCtrl.text.trim()),
    );
    setState(() {
      _controller.agregar(articulo);
      _resultado = null;
      _nombreCtrl.clear();
      _precioCtrl.clear();
    });
  }

  void _eliminar(int index) {
    setState(() {
      _controller.eliminar(index);
      _resultado = null;
    });
  }

  void _calcular() {
    if (_controller.articulos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Agregue al menos un artículo.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    setState(() => _resultado = _controller.calcular());
  }

  void _limpiar() {
    setState(() {
      _controller.limpiar();
      _resultado = null;
    });
  }

  /// Color según tramo de precio del artículo.
  Color _colorTramo(ArticuloModel a) {
    if (a.precio >= 200) return Colors.purple.shade100;
    if (a.precio >= 100) return Colors.blue.shade100;
    return Colors.teal.shade100;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ej. 4.8 — Artículos en Promoción'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_controller.articulos.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Limpiar lista',
              onPressed: _limpiar,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Enunciado
            Card(
              color: theme.colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Descuentos por tramo de precio:',
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    _TramoRow(color: Colors.purple,
                        texto: 'Precio ≥ \$200  →  15 % de descuento'),
                    _TramoRow(color: Colors.blue,
                        texto: '\$100 ≤ precio < \$200  →  12 % de descuento'),
                    _TramoRow(color: Colors.teal,
                        texto: 'Precio < \$100  →  10 % de descuento'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Formulario de ingreso
            Form(
              key: _formKey,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Agregar artículo:',
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      CustomTextField(
                        label: 'Nombre del artículo',
                        hint: 'Ej. Audífonos',
                        controller: _nombreCtrl,
                        prefixIcon: Icons.shopping_bag_outlined,
                        validator: _controller.validarNombre,
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        label: 'Precio (USD)',
                        hint: '0.00',
                        controller: _precioCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        prefixIcon: Icons.attach_money,
                        validator: _controller.validarPrecio,
                      ),
                      const SizedBox(height: 12),
                      CustomButton(
                        label: 'Agregar artículo',
                        icon: Icons.add_circle_outline,
                        onPressed: _agregar,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Lista de artículos
            if (_controller.articulos.isNotEmpty) ...[
              Text(
                'Artículos registrados (${_controller.articulos.length}):',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _controller.articulos.length,
                separatorBuilder: (_, __) => const SizedBox(height: 6),
                itemBuilder: (context, index) {
                  final a = _controller.articulos[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: _colorTramo(a),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                          child: Text('${index + 1}')),
                      title: Text(a.nombre,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600)),
                      subtitle: Text(
                        'Precio: \$${a.precio.toStringAsFixed(2)} | '
                            '${a.etiquetaDescuento}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '-\$${a.montoDescuento.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600),
                              ),
                              Text(
                                '\$${a.costoFinal.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.red),
                            onPressed: () => _eliminar(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              CustomButton(
                label: 'Calcular Total',
                icon: Icons.calculate_outlined,
                onPressed: _calcular,
                backgroundColor: Colors.green.shade700,
              ),
            ] else
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    'Agregue artículos para calcular el total a pagar.',
                    style: TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

            // Resultado
            if (_resultado != null) ...[
              const SizedBox(height: 20),
              Card(
                elevation: 3,
                color: theme.colorScheme.secondaryContainer,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Resumen de la compra',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      PriceLabel(
                          label: 'Subtotal (sin descuento):',
                          amount: _resultado!.subtotal),
                      PriceLabel(
                          label: 'Total descuentos:',
                          amount: _resultado!.totalDescuentos),
                      const Divider(),
                      PriceLabel(
                          label: 'TOTAL A PAGAR:',
                          amount: _resultado!.totalAPagar,
                          highlight: true),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TramoRow extends StatelessWidget {
  final Color color;
  final String texto;
  const _TramoRow({required this.color, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 8),
          Text(texto, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}