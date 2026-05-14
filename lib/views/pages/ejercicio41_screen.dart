import 'package:flutter/material.dart';
import '../../controllers/profesor_controller.dart';
import '../../models/profesor_model.dart';
import '../atoms/custom_button.dart';
import '../atoms/custom_text_field.dart';

/// **Página** — Ejercicio 4.1: Salario del profesor con incremento anual.
///
/// Muestra el salario recibido en cada uno de los 6 años y el total acumulado.
/// Pertenece a la capa View de la arquitectura MVC.
class Ejercicio41Screen extends StatefulWidget {
  const Ejercicio41Screen({super.key});

  @override
  State<Ejercicio41Screen> createState() => _Ejercicio41ScreenState();
}

class _Ejercicio41ScreenState extends State<Ejercicio41Screen> {
  final _formKey = GlobalKey<FormState>();
  final _salarioCtrl = TextEditingController(text: '1500');
  final _controller = ProfesorController();
  ProfesorModel? _resultado;

  @override
  void dispose() {
    _salarioCtrl.dispose();
    super.dispose();
  }

  void _calcular() {
    if (!_formKey.currentState!.validate()) return;
    final salario = double.parse(_salarioCtrl.text.trim());
    setState(() {
      _resultado = _controller.calcular(salarioInicial: salario);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ej. 4.1 — Salario Profesor'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Enunciado
              Card(
                color: theme.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    'Un profesor tiene un salario inicial e recibe un incremento '
                        'del 10 % anual durante 6 años. '
                        'Se muestra el salario de cada año y el total acumulado.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Entrada
              CustomTextField(
                label: 'Salario inicial (USD)',
                hint: '1500.00',
                controller: _salarioCtrl,
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
                prefixIcon: Icons.attach_money,
                validator: _controller.validarSalario,
              ),
              const SizedBox(height: 14),
              CustomButton(
                label: 'Calcular',
                icon: Icons.calculate_outlined,
                onPressed: _calcular,
              ),
              const SizedBox(height: 20),

              // Resultados
              if (_resultado != null) ...[
                Text('Salario por año',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...List.generate(_resultado!.anios, (i) {
                  final s = _resultado!.salariosPorAnio[i];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${i + 1}')),
                      title: Text('Año ${i + 1}'),
                      trailing: Text(
                        '\$${s.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                Card(
                  color: theme.colorScheme.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _ResultRow(
                          label: 'Salario al año 6:',
                          value:
                          '\$${_resultado!.salarioFinal.toStringAsFixed(2)}',
                        ),
                        const Divider(),
                        _ResultRow(
                          label: 'Total acumulado (6 años):',
                          value:
                          '\$${_resultado!.totalAcumulado.toStringAsFixed(2)}',
                          highlight: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _ResultRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontWeight:
                highlight ? FontWeight.bold : FontWeight.normal,
                fontSize: highlight ? 15 : 13)),
        Text(value,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: highlight ? 16 : 14,
                color: highlight
                    ? Theme.of(context).colorScheme.primary
                    : null)),
      ],
    );
  }
}