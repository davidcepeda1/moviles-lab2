import '../models/product_model.dart';
import '../models/sale_model.dart';
import '../models/vendor_model.dart';

/// Controlador principal para la gestión de ventas.
///
/// Actúa como intermediario entre la capa Model y la capa View,
/// aplicando las reglas de negocio definidas en [SaleModel]:
///   - IVA: 15 %
///   - Descuento: 20 % cuando el subtotal supera USD 2 000
///   - Comisión del vendedor: 5 % sobre el subtotal bruto
///
/// Pertenece a la capa Controller de la arquitectura MVC.
class SaleController {
  // ─── Estado interno ─────────────────────────────────────────────────────

  final VendorModel vendor;
  final List<ProductModel> _products = [];

  SaleController({required this.vendor});

  // ─── Acceso a productos ─────────────────────────────────────────────────

  /// Lista de productos actualmente registrados.
  List<ProductModel> get products => List.unmodifiable(_products);

  /// Agrega un producto a la lista de la venta actual.
  void addProduct(ProductModel product) {
    _products.add(product);
  }

  /// Elimina el producto en la posición [index].
  void removeProduct(int index) {
    if (index >= 0 && index < _products.length) {
      _products.removeAt(index);
    }
  }

  /// Elimina todos los productos de la venta.
  void clearProducts() => _products.clear();

  // ─── Cálculo de venta ────────────────────────────────────────────────────

  /// Genera un [SaleModel] a partir de los productos registrados.
  ///
  /// Lanza [StateError] si no hay productos.
  SaleModel calcularVenta() {
    if (_products.isEmpty) {
      throw StateError('No hay productos registrados en la venta.');
    }
    return SaleModel(products: List.from(_products));
  }

  /// Devuelve el sueldo total del vendedor incluyendo comisión de [sale].
  double calcularSueldoVendedor(SaleModel sale) {
    return vendor.totalSalary(sale.comisionVendedor);
  }

  // ─── Validaciones ────────────────────────────────────────────────────────

  /// Valida que el nombre del producto no esté vacío.
  String? validarNombre(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El nombre del producto es obligatorio.';
    }
    return null;
  }

  /// Valida que el precio sea un número positivo.
  String? validarPrecio(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese un precio válido.';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'El precio debe ser mayor a cero.';
    }
    return null;
  }

  /// Valida que la cantidad sea un entero positivo.
  String? validarCantidad(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese una cantidad válida.';
    }
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'La cantidad debe ser mayor a cero.';
    }
    return null;
  }
}