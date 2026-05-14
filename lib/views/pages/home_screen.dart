import 'package:flutter/material.dart';
import '../atoms/custom_button.dart';

/// **Página** — Pantalla principal (Home Screen).
///
/// Presenta el menú completo de la aplicación con acceso al Problema 1
/// (ventas con IVA) y a los cuatro ejercicios del Problema 2.
///
/// Pertenece a la capa View de la arquitectura MVC.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Encabezado
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.phone_android,
                        size: 56,
                        color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 10),
                    Text(
                      'Aplicaciones Móviles',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Laboratorio 2 — Atomic Design + MVC',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ── PROBLEMA 1 ─────────────────────────────────────────────
            _SectionHeader(title: 'Problema 1', color: Colors.indigo),
            const SizedBox(height: 8),
            _MenuCard(
              icon: Icons.receipt_long_outlined,
              title: 'Ventas con IVA y Descuento',
              subtitle:
              'IVA 15 % · descuento 20 % si supera \$2 000 · sueldo vendedor',
              accentColor: Colors.indigo,
              onTap: () => Navigator.pushNamed(context, '/sale'),
            ),

            const SizedBox(height: 24),

            // ── PROBLEMA 2 ─────────────────────────────────────────────
            _SectionHeader(title: 'Problema 2', color: Colors.teal),
            const SizedBox(height: 8),
            _MenuCard(
              icon: Icons.school_outlined,
              badge: '4.1',
              title: 'Salario del Profesor',
              subtitle:
              'Incremento 10 % anual durante 6 años · salario por año y total',
              accentColor: Colors.teal,
              onTap: () => Navigator.pushNamed(context, '/ejercicio41'),
            ),
            const SizedBox(height: 10),
            _MenuCard(
              icon: Icons.fastfood_outlined,
              badge: '4.2',
              title: 'El Náufrago Satisfecho',
              subtitle:
              'Hamburguesas S/D/T · cargo tarjeta 5 % · total a pagar',
              accentColor: Colors.orange,
              onTap: () => Navigator.pushNamed(context, '/ejercicio42'),
            ),
            const SizedBox(height: 10),
            _MenuCard(
              icon: Icons.bar_chart_outlined,
              badge: '4.3',
              title: 'Conteo de Números',
              subtitle:
              'N cantidades · contar ceros, negativos y positivos',
              accentColor: Colors.deepPurple,
              onTap: () => Navigator.pushNamed(context, '/ejercicio43'),
            ),
            const SizedBox(height: 10),
            _MenuCard(
              icon: Icons.sell_outlined,
              badge: '4.8',
              title: 'Artículos en Promoción',
              subtitle:
              'Descuento 15 % / 12 % / 10 % según tramo de precio',
              accentColor: Colors.green,
              onTap: () => Navigator.pushNamed(context, '/ejercicio48'),
            ),

            const SizedBox(height: 28),
            CustomButton(
              label: 'Acerca de esta app',
              icon: Icons.info_outline,
              onPressed: () => _showAboutDialog(context),
              backgroundColor: Colors.grey.shade600,
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Acerca de la aplicación'),
        content: const Text(
          'Laboratorio 2 — Atomic Design y Componentes UI\n\n'
              'Asignatura: Desarrollo de Aplicaciones Móviles\n'
              'Universidad de las Fuerzas Armadas ESPE\n'
              'Ingeniería en Software — 2026\n\n'
              'Autores:\n'
              '• Cepeda David\n'
              '• Cuzco Alex\n'
              '• Manangón Zaith\n'
              '• Raura Andrea',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Color color;
  const _SectionHeader({required this.title, required this.color});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 5,
            height: 22,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 8),
        Text(title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String? badge;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: accentColor.withOpacity(0.15),
                    child: Icon(icon, color: accentColor, size: 26),
                  ),
                  if (badge != null)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(6)),
                        child: Text(badge!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 14)),
                    const SizedBox(height: 3),
                    Text(subtitle,
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: accentColor),
            ],
          ),
        ),
      ),
    );
  }
}