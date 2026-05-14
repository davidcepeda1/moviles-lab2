import 'package:flutter/material.dart';
import '../../controllers/hamburguesa_controller.dart';
import '../../models/hamburguesa_model.dart';
import '../atoms/custom_button.dart';
import '../atoms/price_label.dart';

/// **Página** — Ejercicio 4.2: El náufrago satisfecho.
///
/// Permite seleccionar hamburguesas (S/D/T) y calcula el total
/// con el cargo del 5 % por tarjeta de crédito.
/// Pertenece a la capa View de la arquitectura MVC.
class Ejercicio42Screen extends StatefulWidget {
  const Ejercicio42Screen({super.key});

  @override
  State<Ejercicio42Screen> createState() => _Ejercicio42ScreenState();
}

class _Ejercicio42ScreenState extends State<Ejercicio42Screen> {
  final _controller = HamburguesaController();
  PedidoHamburguesaModel? _resultado;

  void _agregar(TipoHamburguesa tipo) {
    setState(() {
      _controller.agregarHamburguesa(tipo);
      _resultado = null;
    });
  }

  void _eliminar(int index) {
    setState(() {
      _controller.eliminar(index);
      _resultado = null;
    });
  }

  void _calcular() {
    if (!_controller.hayPedidos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Agregue al menos una hamburguesa.'),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ej. 4.2 — El Náufrago Satisfecho'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_controller.hayPedidos)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Limpiar pedido',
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
                child: Text(
                  'Seleccione las hamburguesas del pedido.\n'
                      'S = \$20 | D = \$25 | T = \$28\n'
                      'Cargo por tarjeta de crédito: 5 %',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Botones de selección
            Text('Agregar hamburguesa:',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: TipoHamburguesa.values.map((tipo) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ElevatedButton(
                      onPressed: () => _agregar(tipo),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Column(
                        children: [
                          Text(tipo.name,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                          Text(tipo.nombre,
                              style: const TextStyle(fontSize: 11)),
                          Text('\$${tipo.precio.toStringAsFixed(0)}',
                              style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Lista del pedido
            if (_controller.pedidos.isNotEmpty) ...[
              Text('Pedido actual (${_controller.pedidos.length} items):',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _controller.pedidos.length,
                separatorBuilder: (_, __) => const SizedBox(height: 4),
                itemBuilder: (context, index) {
                  final tipo = _controller.pedidos[index];
                  return ListTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    tileColor: theme.colorScheme.primaryContainer,
                    leading: CircleAvatar(
                      child: Text(tipo.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                    ),
                    title: Text('Hamburguesa ${tipo.nombre}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('\$${tipo.precio.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline,
                              color: Colors.red),
                          onPressed: () => _eliminar(index),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              CustomButton(
                label: 'Calcular Total',
                icon: Icons.receipt_long_outlined,
                onPressed: _calcular,
              ),
            ] else
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    'Seleccione hamburguesas para armar el pedido.',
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
                      Text('Resumen del Pedido',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      ...TipoHamburguesa.values.map((tipo) {
                        final cnt = _resultado!.countTipo(tipo);
                        if (cnt == 0) return const SizedBox.shrink();
                        return PriceLabel(
                          label:
                          '${tipo.nombre} × $cnt:',
                          amount: tipo.precio * cnt,
                        );
                      }),
                      const Divider(),
                      PriceLabel(
                          label: 'Subtotal:',
                          amount: _resultado!.subtotal),
                      PriceLabel(
                          label: 'Cargo tarjeta (5 %):',
                          amount: _resultado!.montoCargo),
                      const Divider(),
                      PriceLabel(
                          label: 'TOTAL A PAGAR:',
                          amount: _resultado!.total,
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