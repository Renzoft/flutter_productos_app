import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/api_constants.dart';
import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';
import '../datasources/api_service.dart';
import '../models/producto_model.dart';

/// Implementación concreta del repositorio de productos.
class ProductoRepositoryImpl implements ProductoRepository {
  final ApiService _apiService;
  static const _tokenKey = 'jwt_token';

  const ProductoRepositoryImpl(this._apiService);

  /// Obtiene el token almacenado para operaciones protegidas.
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  @override
  Future<List<Producto>> listar() async {
    final response = await _apiService.get(ApiConstants.productos);

    final dataList = response['data'] as List<dynamic>;
    return dataList
        .map((json) =>
            ProductoModel.fromJson(json as Map<String, dynamic>).toEntity())
        .toList();
  }

  @override
  Future<List<Producto>> buscar(String query) async {
    final response = await _apiService.get(
      ApiConstants.buscarProductos,
      queryParams: {'q': query},
    );

    final dataList = response['data'] as List<dynamic>;
    return dataList
        .map((json) =>
            ProductoModel.fromJson(json as Map<String, dynamic>).toEntity())
        .toList();
  }

  @override
  Future<Producto> obtener(int id) async {
    final response = await _apiService.get(ApiConstants.producto(id));

    final data = response['data'] as Map<String, dynamic>;
    return ProductoModel.fromJson(data).toEntity();
  }

  @override
  Future<Producto> crear(Map<String, dynamic> data) async {
    final token = await _getToken();
    final response = await _apiService.post(
      ApiConstants.productos,
      body: data,
      token: token,
    );

    final responseData = response['data'] as Map<String, dynamic>;
    return ProductoModel.fromJson(responseData).toEntity();
  }

  @override
  Future<Producto> actualizar(int id, Map<String, dynamic> data) async {
    final token = await _getToken();
    final response = await _apiService.put(
      ApiConstants.producto(id),
      body: data,
      token: token,
    );

    final responseData = response['data'] as Map<String, dynamic>;
    return ProductoModel.fromJson(responseData).toEntity();
  }

  @override
  Future<Producto> eliminar(int id) async {
    final token = await _getToken();
    final response = await _apiService.delete(
      ApiConstants.producto(id),
      token: token,
    );

    final responseData = response['data'] as Map<String, dynamic>;
    return ProductoModel.fromJson(responseData).toEntity();
  }
}
