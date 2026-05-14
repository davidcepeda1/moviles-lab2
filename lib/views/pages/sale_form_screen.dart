import 'package:flutter/material.dart';
import '../../controllers/sale_controller.dart';
import '../../models/product_model.dart';
import '../../models/vendor_model.dart';
import '../molecules/product_form_row.dart';
import '../organisms/product_list_organism.dart';
import '../atoms/custom_button.dart';

/// **Página** — Pantalla de registro de productos y cálculo de venta.
///
/// El usuario ingresa los datos de cada producto; la pantalla usa
/// [SaleController] para validar entradas, gestionar la lista y,
/// al presionar "Calcular", genera el modelo de venta y navega a
/// la pantalla de factura mediante [Navigator.pushNamed] (navegación push).
///
/// Pertenece a la capa View de la arquitectura MVC.
class SaleFormScreen extends StatefulWidget {
  const SaleFormScreen({super.key});

  @override
  State<SaleFormScreen> createState() => _SaleFormScreenState();
}

class _SaleFormScreenState extends State<SaleFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controladores de texto para el formulario de productos
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _quantityCtrl = TextEditingController();

  // El vendedor está predefinido para esta demo; en producción se recibiría
  // por argumentos de ruta o inyección de dependencia.
  late final SaleController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SaleController(
      vendor: const VendorModel(name: 'Andrea Raura', baseSalary: 600.0),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _quantityCtrl.dispose();
    super.dispose();
  }

  // ─── Acciones ─────────────────────────────────────────────────────────────

  void _addProduct() {
    if (!_formKey.currentState!.validate()) return;

    final product = ProductModel(
      name: _nameCtrl.text.trim(),
      price: double.parse(_priceCtrl.text.trim()),
      quantity: int.parse(_quantityCtrl.text.trim()),
    );

    setState(() {
      _controller.addProduct(product);
      _nameCtrl.clear();
      _priceCtrl.clear();
      _quantityCtrl.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Producto "${product.name}" agregado.'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _removeProduct(int index) {
    setState(() => _controller.removeProduct(index));
  }

  void _calculateAndNavigate() {
    if (_controller.products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Agregue al menos un producto para continuar.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final sale = _controller.calcularVenta();
    final sueldoTotal = _controller.calcularSueldoVendedor(sale);

    // Navegación push hacia la pantalla de factura.
    Navigator.pushNamed(
      context,
      '/invoice',
      arguments: {
        'sale': sale,
        'vendor': _controller.vendor,
        'sueldoTotal': sueldoTotal,
      },
    );
  }

  void _clearAll() {
    setState(() => _controller.clearProducts());
  }

  // ─── UI ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Venta'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        // Navigator.pop — regresa a la pantalla anterior.
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_controller.products.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Limpiar lista',
              onPressed: _clearAll,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Molécula: formulario de producto
              ProductFormRow(
                nameController: _nameCtrl,
                priceController: _priceCtrl,
                quantityController: _quantityCtrl,
                onAdd: _addProduct,
                validateName: _controller.validarNombre,
                validatePrice: _controller.validarPrecio,
                validateQuantity: _controller.validarCantidad,
              ),

              const SizedBox(height: 20),

              // Organismo: lista de productos
              ProductListOrganism(
                products: _controller.products,
                onRemove: _removeProduct,
              ),

              const SizedBox(height: 24),

              // Botón de cálculo — navega a la pantalla de factura
              CustomButton(
                label: 'Calcular y Ver Factura',
                icon: Icons.calculate_outlined,
                onPressed: _calculateAndNavigate,
                backgroundColor: Colors.green.shade700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}