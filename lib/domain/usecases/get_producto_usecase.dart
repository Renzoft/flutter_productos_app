import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';

/// Caso de uso: Obtener un producto por ID.
class GetProductoUseCase {
  final ProductoRepository _repository;

  const GetProductoUseCase(this._repository);

  Future<Producto> call(int id) {
    return _repository.obtener(id);
  }
}
