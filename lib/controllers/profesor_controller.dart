import '../models/profesor_model.dart';

/// Controlador para el ejercicio 4.1 — Salario del profesor.
///
/// Gestiona la validación y creación del modelo [ProfesorModel].
class ProfesorController {
  static const double salarioInicialDefault = 1500.0;
  static const double tasaDefault = 0.10;
  static const int aniosDefault = 6;

  String? validarSalario(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese el salario inicial.';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'El salario debe ser un valor positivo.';
    }
    return null;
  }

  /// Construye el modelo con los parámetros del ejercicio.
  ProfesorModel calcular({
    double salarioInicial = salarioInicialDefault,
  }) {
    return ProfesorModel(
      salarioInicial: salarioInicial,
      tasaIncremento: tasaDefault,
      anios: aniosDefault,
    );
  }
}