/// Modelo que representa un producto dentro de una venta.
/// Pertenece a la capa Model de la arquitectura MVC.
class ProductModel {
  final String name;
  final double price;
  final int quantity;

  const ProductModel({
    required this.name,
    required this.price,
    required this.quantity,
  });

  /// Subtotal del producto (precio × cantidad).
  double get subtotal => price * quantity;

  /// Crea una copia del producto con campos opcionales modificados.
  ProductModel copyWith({String? name, double? price, int? quantity}) {
    return ProductModel(
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  String toString() =>
      'ProductModel(name: $name, price: $price, quantity: $quantity)';
}