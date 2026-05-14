/// Modelo que representa al vendedor con su información salarial.
/// Pertenece a la capa Model de la arquitectura MVC.
class VendorModel {
  final String name;

  /// Salario base mensual del vendedor (USD).
  final double baseSalary;

  const VendorModel({
    required this.name,
    required this.baseSalary,
  });

  /// Calcula el sueldo total sumando el salario base y la comisión ganada.
  double totalSalary(double commission) => baseSalary + commission;

  @override
  String toString() =>
      'VendorModel(name: $name, baseSalary: $baseSalary)';
}