/// Modelo para el ejercicio 4.3 — Conteo de ceros, negativos y positivos.
///
/// Dadas N cantidades ingresadas por el usuario, el modelo determina
/// cuántas son cero, cuántas son menores a cero y cuántas son mayores a cero.
class NumeroModel {
  final List<double> numeros;

  const NumeroModel({required this.numeros});

  /// Cantidad de valores exactamente iguales a cero.
  int get cantidadCeros =>
      numeros.where((n) => n == 0).length;

  /// Cantidad de valores negativos (menores a cero).
  int get cantidadNegativos =>
      numeros.where((n) => n < 0).length;

  /// Cantidad de valores positivos (mayores a cero).
  int get cantidadPositivos =>
      numeros.where((n) => n > 0).length;

  /// Total de números ingresados.
  int get total => numeros.length;
}