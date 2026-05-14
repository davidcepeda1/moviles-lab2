import '../models/hamburguesa_model.dart';

/// Controlador para el ejercicio 4.2 — El náufrago satisfecho.
///
/// Administra la lista de hamburguesas pedidas y genera el
/// modelo de pedido para el cálculo del total.
class HamburguesaController {
  final List<TipoHamburguesa> _pedidos = [];

  List<TipoHamburguesa> get pedidos => List.unmodifiable(_pedidos);

  void agregarHamburguesa(TipoHamburguesa tipo) => _pedidos.add(tipo);

  void eliminar(int index) {
    if (index >= 0 && index < _pedidos.length) _pedidos.removeAt(index);
  }

  void limpiar() => _pedidos.clear();

  bool get hayPedidos => _pedidos.isNotEmpty;

  PedidoHamburguesaModel calcular() {
    if (_pedidos.isEmpty) {
      throw StateError('No hay hamburguesas en el pedido.');
    }
    return PedidoHamburguesaModel(pedidos: List.from(_pedidos));
  }
}