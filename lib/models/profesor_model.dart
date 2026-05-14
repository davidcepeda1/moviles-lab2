/// Modelo para el ejercicio 4.1 — Salario del profesor con incremento anual.
///
/// Un profesor tiene un salario inicial de \$1 500 y recibe un incremento
/// del 10 % anual durante 6 años. El modelo calcula el salario de cada año
/// y el total acumulado percibido.
class ProfesorModel {
  final double salarioInicial;
  final double tasaIncremento; // p.ej. 0.10 = 10 %
  final int anios;             // 6

  const ProfesorModel({
    required this.salarioInicial,
    this.tasaIncremento = 0.10,
    this.anios = 6,
  });

  /// Lista de salarios anuales [año 1 … año N].
  List<double> get salariosPorAnio {
    final List<double> result = [];
    double salario = salarioInicial;
    for (int i = 0; i < anios; i++) {
      salario = salario * (1 + tasaIncremento);
      result.add(salario);
    }
    return result;
  }

  /// Salario al finalizar el período completo.
  double get salarioFinal => salariosPorAnio.last;

  /// Suma de todos los salarios cobrados durante los [anios] años
  /// (sin contar el salario inicial ya que no fue «recibido» durante el período).
  double get totalAcumulado =>
      salariosPorAnio.fold(0.0, (sum, s) => sum + s);
}