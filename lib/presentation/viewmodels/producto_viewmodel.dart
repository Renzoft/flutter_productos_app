import 'package:flutter/foundation.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/producto.dart';
import '../../domain/usecases/get_productos_usecase.dart';
import '../../domain/usecases/search_productos_usecase.dart';
import '../../domain/usecases/get_producto_usecase.dart';
import '../../domain/usecases/create_producto_usecase.dart';
import '../../domain/usecases/update_producto_usecase.dart';
import '../../domain/usecases/delete_producto_usecase.dart';

/// ViewModel de productos (MVVM).
/// Gestiona el estado del CRUD de productos y notifica a la UI.
class ProductoViewModel extends ChangeNotifier {
  final GetProductosUseCase _getProductos;
  final SearchProductosUseCase _searchProductos;
  final GetProductoUseCase _getProducto;
  final CreateProductoUseCase _createProducto;
  final UpdateProductoUseCase _updateProducto;
  final DeleteProductoUseCase _deleteProducto;

  ProductoViewModel({
    required GetProductosUseCase getProductos,
    required SearchProductosUseCase searchProductos,
    required GetProductoUseCase getProducto,
    required CreateProductoUseCase createProducto,
    required UpdateProductoUseCase updateProducto,
    required DeleteProductoUseCase deleteProducto,
  })  : _getProductos = getProductos,
        _searchProductos = searchProductos,
        _getProducto = getProducto,
        _createProducto = createProducto,
        _updateProducto = updateProducto,
        _deleteProducto = deleteProducto;

  // ── Estado ──────────────────────────────────────────────────
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<Producto> _productos = [];
  List<Producto> get productos => _productos;

  Producto? _productoSeleccionado;
  Producto? get productoSeleccionado => _productoSeleccionado;

  String? _successMessage;
  String? get successMessage => _successMessage;

  // ── Acciones ────────────────────────────────────────────────

  /// Carga todos los productos activos.
  Future<void> cargarProductos() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _productos = await _getProductos();
      _isLoading = false;
      notifyListeners();
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar productos: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Busca productos por nombre o categoría.
  Future<void> buscar(String query) async {
    if (query.trim().isEmpty) {
      await cargarProductos();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _productos = await _searchProductos(query);
      _isLoading = false;
      notifyListeners();
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error en la búsqueda: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Obtiene un producto por su ID.
  Future<void> obtener(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _productoSeleccionado = await _getProducto(id);
      _isLoading = false;
      notifyListeners();
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al obtener producto: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Crea un nuevo producto.
  Future<bool> crear(Map<String, dynamic> data) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      await _createProducto(data);
      _successMessage = 'Producto creado correctamente';
      _isLoading = false;
      notifyListeners();
      await cargarProductos();
      return true;
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Error al crear producto: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza un producto existente.
  Future<bool> actualizar(int id, Map<String, dynamic> data) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      _productoSeleccionado = await _updateProducto(id, data);
      _successMessage = 'Producto actualizado correctamente';
      _isLoading = false;
      notifyListeners();
      await cargarProductos();
      return true;
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Error al actualizar producto: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Elimina (lógicamente) un producto.
  Future<bool> eliminar(int id) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      await _deleteProducto(id);
      _successMessage = 'Producto eliminado correctamente';
      _productoSeleccionado = null;
      _isLoading = false;
      notifyListeners();
      await cargarProductos();
      return true;
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Error al eliminar producto: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Limpia mensajes de estado.
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Limpia el producto seleccionado.
  void clearSeleccionado() {
    _productoSeleccionado = null;
  }
}
