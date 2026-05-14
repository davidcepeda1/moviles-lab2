import 'product_model.dart';

/// Modelo que encapsula los datos de una venta completa.
/// Aplica IVA del 15 % y descuento del 20 % cuando el subtotal supera los 2 000 USD.
/// Pertenece a la capa Model de la arquitectura MVC.
class SaleModel {
  /// Tasa de IVA aplicada (15 %).
  static const double ivaRate = 0.15;

  /// Umbral a partir del cual se aplica el descuento (USD 2 000).
  static const double discountThreshold = 2000.0;

  /// Tasa de descuento aplicada cuando se supera el umbral (20 %).
  static const double discountRate = 0.20;

  /// Tasa de comisión del vendedor sobre el subtotal bruto (5 %).
  static const double commissionRate = 0.05;

  final List<ProductModel> products;

  const SaleModel({required this.products});

  // ─── Cálculos derivados ─────────────────────────────────────────────────

  /// Suma de subtotales de todos los productos (sin descuento ni IVA).
  double get subtotalBruto =>
      products.fold(0.0, (sum, p) => sum + p.subtotal);

  /// Indica si la venta supera el umbral de descuento.
  bool get aplicaDescuento => subtotalBruto > discountThreshold;

  /// Monto del descuento calculado.
  double get montoDescuento =>
      aplicaDescuento ? subtotalBruto * discountRate : 0.0;

  /// Subtotal luego de aplicar el descuento.
  double get subtotalNeto => subtotalBruto - montoDescuento;

  /// Monto del IVA calculado sobre el subtotal neto.
  double get montoIva => subtotalNeto * ivaRate;

  /// Total a pagar por el cliente (subtotal neto + IVA).
  double get total => subtotalNeto + montoIva;

  /// Comisión del vendedor calculada sobre el subtotal bruto.
  double get comisionVendedor => subtotalBruto * commissionRate;

  @override
  String toString() =>
      'SaleModel(subtotalBruto: $subtotalBruto, total: $total)';
}