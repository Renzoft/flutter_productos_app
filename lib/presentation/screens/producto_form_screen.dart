import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/producto.dart';
import '../viewmodels/producto_viewmodel.dart';
import '../widgets/custom_text_field.dart';

/// Pantalla de formulario para crear o editar un producto.
class ProductoFormScreen extends StatefulWidget {
  const ProductoFormScreen({super.key});

  @override
  State<ProductoFormScreen> createState() => _ProductoFormScreenState();
}

class _ProductoFormScreenState extends State<ProductoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _categoriaController = TextEditingController();
  final _precioController = TextEditingController();
  final _stockController = TextEditingController();

  Producto? _productoExistente;
  bool _isEditing = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Si recibe un producto como argumento, se está editando.
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Producto && !_isEditing) {
      _productoExistente = args;
      _isEditing = true;
      _nombreController.text = args.nombre;
      _descripcionController.text = args.descripcion;
      _categoriaController.text = args.categoria;
      _precioController.text = args.precio.toStringAsFixed(2);
      _stockController.text = args.stock.toString();
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _categoriaController.dispose();
    _precioController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final vm = context.read<ProductoViewModel>();
    final data = {
      'nombre': _nombreController.text.trim(),
      'descripcion': _descripcionController.text.trim(),
      'categoria': _categoriaController.text.trim(),
      'precio': double.parse(_precioController.text.trim()),
      'stock': int.parse(_stockController.text.trim()),
    };

    bool success;
    if (_productoExistente != null) {
      success = await vm.actualizar(_productoExistente!.id!, data);
    } else {
      success = await vm.crear(data);
    }

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _productoExistente != null
                ? 'Producto actualizado correctamente'
                : 'Producto creado correctamente',
          ),
          backgroundColor: AppTheme.cardDark,
        ),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = _productoExistente != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Producto' : 'Nuevo Producto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Icono decorativo ──────────────────────────
              Center(
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isEdit
                        ? Icons.edit_note_rounded
                        : Icons.add_business_rounded,
                    size: 36,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  isEdit
                      ? 'Modifica los campos necesarios'
                      : 'Completa los datos del producto',
                  style: TextStyle(
                    color: AppTheme.textSecondary.withValues(alpha: 0.7),
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // ── Campos ────────────────────────────────────
              CustomTextField(
                controller: _nombreController,
                label: 'Nombre',
                hint: 'Ej: Laptop Lenovo ThinkPad',
                prefixIcon: Icons.label_outline_rounded,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descripcionController,
                label: 'Descripción',
                hint: 'Descripción breve del producto',
                prefixIcon: Icons.description_outlined,
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _categoriaController,
                label: 'Categoría',
                hint: 'Ej: Tecnología, Accesorios',
                prefixIcon: Icons.category_outlined,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'La categoría es obligatoria';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _precioController,
                      label: 'Precio (S/)',
                      hint: '0.00',
                      prefixIcon: Icons.attach_money_rounded,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Obligatorio';
                        }
                        final precio = double.tryParse(value.trim());
                        if (precio == null || precio < 0) {
                          return 'Precio inválido';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: CustomTextField(
                      controller: _stockController,
                      label: 'Stock',
                      hint: '0',
                      prefixIcon: Icons.inventory_outlined,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Obligatorio';
                        }
                        final stock = int.tryParse(value.trim());
                        if (stock == null || stock < 0) {
                          return 'Stock inválido';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ── Error ─────────────────────────────────────
              Consumer<ProductoViewModel>(
                builder: (context, vm, _) {
                  if (vm.errorMessage != null) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppTheme.errorColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.errorColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline_rounded,
                              color: AppTheme.errorColor, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              vm.errorMessage!,
                              style: const TextStyle(
                                color: AppTheme.errorColor,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              // ── Botón ─────────────────────────────────────
              Consumer<ProductoViewModel>(
                builder: (context, vm, _) {
                  return SizedBox(
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: vm.isLoading ? null : _handleSubmit,
                      icon: vm.isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              isEdit
                                  ? Icons.save_rounded
                                  : Icons.add_rounded,
                              size: 20,
                            ),
                      label: Text(
                        isEdit ? 'Guardar Cambios' : 'Crear Producto',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
