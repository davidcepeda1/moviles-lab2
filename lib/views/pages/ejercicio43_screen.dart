import 'package:flutter/material.dart';
import '../../controllers/numero_controller.dart';
import '../../models/numero_model.dart';
import '../atoms/custom_button.dart';
import '../atoms/custom_text_field.dart';

/// **Página** — Ejercicio 4.3: Conteo de ceros, negativos y positivos.
///
/// El usuario ingresa N cantidades; la app determina cuántas son cero,
/// cuántas son negativas y cuántas son positivas.
/// Pertenece a la capa View de la arquitectura MVC.
class Ejercicio43Screen extends StatefulWidget {
  const Ejercicio43Screen({super.key});

  @override
  State<Ejercicio43Screen> createState() => _Ejercicio43ScreenState();
}

class _Ejercicio43ScreenState extends State<Ejercicio43Screen> {
  final _formKey = GlobalKey<FormState>();
  final _numCtrl = TextEditingController();
  final _controller = NumeroController();
  NumeroModel? _resultado;

  @override
  void dispose() {
    _numCtrl.dispose();
    super.dispose();
  }

  void _agregar() {
    if (!_formKey.currentState!.validate()) return;
    final valor = double.parse(_numCtrl.text.trim());
    setState(() {
      _controller.agregar(valor);
      _resultado = null;
      _numCtrl.clear();
    });
  }

  void _eliminar(int index) {
    setState(() {
      _controller.eliminar(index);
      _resultado = null;
    });
  }

  void _calcular() {
    if (_controller.numeros.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingrese al menos un número.'),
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
        title: const Text('Ej. 4.3 — Conteo de Números'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_controller.numeros.isNotEmpty)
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
                child: Text(
                  'Ingrese N cantidades. El algoritmo determinará cuántas '
                      'son cero, cuántas son menores a cero y cuántas son '
                      'mayores a cero.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Formulario de ingreso
            Form(
              key: _formKey,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Número',
                      hint: 'Ej. -5, 0, 3.7',
                      controller: _numCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: true, decimal: true),
                      prefixIcon: Icons.exposure,
                      validator: _controller.validarNumero,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: ElevatedButton(
                      onPressed: _agregar,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Icon(Icons.add),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Lista de números ingresados
            if (_controller.numeros.isNotEmpty) ...[
              Text(
                'Números ingresados (${_controller.numeros.length}):',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: List.generate(_controller.numeros.length, (i) {
                  final n = _controller.numeros[i];
                  Color chipColor;
                  if (n > 0) {
                    chipColor = Colors.green.shade100;
                  } else if (n < 0) {
                    chipColor = Colors.red.shade100;
                  } else {
                    chipColor = Colors.grey.shade200;
                  }
                  return Chip(
                    backgroundColor: chipColor,
                    label: Text(
                      n == n.truncateToDouble()
                          ? n.toInt().toString()
                          : n.toStringAsFixed(2),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    deleteIcon: const Icon(Icons.close, size: 16),
                    onDeleted: () => _eliminar(i),
                  );
                }),
              ),
              const SizedBox(height: 16),
              CustomButton(
                label: 'Calcular Conteo',
                icon: Icons.bar_chart,
                onPressed: _calcular,
              ),
            ] else
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    'Ingrese números usando el campo de arriba.',
                    style: TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

            // Resultado
            if (_resultado != null) ...[
              const SizedBox(height: 20),
              Text('Resultado del conteo:',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Row(
                children: [
                  _CountCard(
                    label: 'Positivos\n(> 0)',
                    count: _resultado!.cantidadPositivos,
                    color: Colors.green,
                    icon: Icons.arrow_upward,
                  ),
                  const SizedBox(width: 8),
                  _CountCard(
                    label: 'Ceros\n(= 0)',
                    count: _resultado!.cantidadCeros,
                    color: Colors.grey,
                    icon: Icons.radio_button_unchecked,
                  ),
                  const SizedBox(width: 8),
                  _CountCard(
                    label: 'Negativos\n(< 0)',
                    count: _resultado!.cantidadNegativos,
                    color: Colors.red,
                    icon: Icons.arrow_downward,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total de números ingresados:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('${_resultado!.total}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18)),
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

/// Tarjeta individual de conteo con color e ícono.
class _CountCard extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final IconData icon;

  const _CountCard({
    required this.label,
    required this.count,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.12),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 6),
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}