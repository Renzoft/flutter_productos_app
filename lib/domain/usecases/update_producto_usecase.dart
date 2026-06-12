import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';

/// Caso de uso: Actualizar un producto existente.
class UpdateProductoUseCase {
  final ProductoRepository _repository;

  const UpdateProductoUseCase(this._repository);

  Future<Producto> call(int id, Map<String, dynamic> data) {
    return _repository.actualizar(id, data);
  }
}
