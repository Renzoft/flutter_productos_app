import '../entities/producto.dart';

/// Contrato abstracto del repositorio de productos.
abstract class ProductoRepository {
  /// Obtiene todos los productos activos.
  Future<List<Producto>> listar();

  /// Busca productos por nombre o categoría.
  Future<List<Producto>> buscar(String query);

  /// Obtiene un producto por su [id].
  Future<Producto> obtener(int id);

  /// Crea un nuevo producto.
  Future<Producto> crear(Map<String, dynamic> data);

  /// Actualiza un producto existente por su [id].
  Future<Producto> actualizar(int id, Map<String, dynamic> data);

  /// Elimina (lógicamente) un producto por su [id].
  Future<Producto> eliminar(int id);
}
