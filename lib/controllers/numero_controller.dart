import '../models/numero_model.dart';

/// Controlador para el ejercicio 4.3 — Conteo de ceros, negativos y positivos.
class NumeroController {
  final List<double> _numeros = [];

  List<double> get numeros => List.unmodifiable(_numeros);

  void agregar(double numero) => _numeros.add(numero);

  void eliminar(int index) {
    if (index >= 0 && index < _numeros.length) _numeros.removeAt(index);
  }

  void limpiar() => _numeros.clear();

  String? validarNumero(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese un número.';
    }
    if (double.tryParse(value.trim()) == null) {
      return 'Valor inválido. Use punto decimal (ej. -3.5).';
    }
    return null;
  }

  NumeroModel calcular() {
    if (_numeros.isEmpty) {
      throw StateError('No hay números ingresados.');
    }
    return NumeroModel(numeros: List.from(_numeros));
  }
}