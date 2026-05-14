/// Modelo para el ejercicio 4.2 — «El náufrago satisfecho».
///
/// Hamburguesería con tres tipos de hamburguesa:
///   S (sencilla) = \$20 | D (doble) = \$25 | T (triple) = \$28
/// Se aplica un cargo del 5 % por uso de tarjeta de crédito.
enum TipoHamburguesa { S, D, T }

extension TipoHamburguesaExt on TipoHamburguesa {
  String get nombre {
    switch (this) {
      case TipoHamburguesa.S: return 'Sencilla';
      case TipoHamburguesa.D: return 'Doble';
      case TipoHamburguesa.T: return 'Triple';
    }
  }

  double get precio {
    switch (this) {
      case TipoHamburguesa.S: return 20.0;
      case TipoHamburguesa.D: return 25.0;
      case TipoHamburguesa.T: return 28.0;
    }
  }
}

class PedidoHamburguesaModel {
  /// Lista de tipos de hamburguesas pedidas.
  final List<TipoHamburguesa> pedidos;

  /// Tasa de cargo por tarjeta de crédito (5 %).
  static const double cargoTarjeta = 0.05;

  const PedidoHamburguesaModel({required this.pedidos});

  /// Subtotal sin cargo de tarjeta.
  double get subtotal =>
      pedidos.fold(0.0, (sum, t) => sum + t.precio);

  /// Monto del cargo por tarjeta de crédito.
  double get montoCargo => subtotal * cargoTarjeta;

  /// Total a pagar incluyendo el cargo de tarjeta.
  double get total => subtotal + montoCargo;

  /// Cantidad de hamburguesas de cada tipo.
  int countTipo(TipoHamburguesa tipo) =>
      pedidos.where((t) => t == tipo).length;
}