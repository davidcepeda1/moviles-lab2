/// Modelo para el ejercicio 4.8 — Artículos con descuento por tramos de precio.
///
/// Reglas de descuento:
///   precio ≥ \$200  → 15 %
///   \$100 ≤ precio < \$200 → 12 %
///   precio < \$100  → 10 %
class ArticuloModel {
  final String nombre;
  final double precio;

  const ArticuloModel({required this.nombre, required this.precio});

  /// Tasa de descuento aplicada según el precio del artículo.
  double get tasaDescuento {
    if (precio >= 200) return 0.15;
    if (precio >= 100) return 0.12;
    return 0.10;
  }

  /// Monto del descuento en dólares.
  double get montoDescuento => precio * tasaDescuento;

  /// Costo final del artículo tras aplicar el descuento.
  double get costoFinal => precio - montoDescuento;

  /// Etiqueta descriptiva de la categoría de descuento.
  String get etiquetaDescuento {
    if (precio >= 200) return '15 % (precio ≥ \$200)';
    if (precio >= 100) return '12 % (\$100 ≤ precio < \$200)';
    return '10 % (precio < \$100)';
  }
}

class CompraArticulosModel {
  final List<ArticuloModel> articulos;

  const CompraArticulosModel({required this.articulos});

  /// Suma de descuentos de todos los artículos.
  double get totalDescuentos =>
      articulos.fold(0.0, (sum, a) => sum + a.montoDescuento);

  /// Total a pagar por todos los artículos (con descuento aplicado).
  double get totalAPagar =>
      articulos.fold(0.0, (sum, a) => sum + a.costoFinal);

  /// Subtotal sin descuentos.
  double get subtotal =>
      articulos.fold(0.0, (sum, a) => sum + a.precio);
}