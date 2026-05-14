import '../models/articulo_model.dart';

/// Controlador para el ejercicio 4.8 — Artículos con descuento por tramos.
class ArticuloController {
  final List<ArticuloModel> _articulos = [];

  List<ArticuloModel> get articulos => List.unmodifiable(_articulos);

  void agregar(ArticuloModel articulo) => _articulos.add(articulo);

  void eliminar(int index) {
    if (index >= 0 && index < _articulos.length) _articulos.removeAt(index);
  }

  void limpiar() => _articulos.clear();

  String? validarNombre(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese el nombre del artículo.';
    }
    return null;
  }

  String? validarPrecio(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese el precio.';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'El precio debe ser mayor a cero.';
    }
    return null;
  }

  CompraArticulosModel calcular() {
    if (_articulos.isEmpty) {
      throw StateError('No hay artículos registrados.');
    }
    return CompraArticulosModel(articulos: List.from(_articulos));
  }
}