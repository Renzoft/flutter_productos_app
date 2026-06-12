import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';

/// Caso de uso: Eliminar (lógicamente) un producto.
class DeleteProductoUseCase {
  final ProductoRepository _repository;

  const DeleteProductoUseCase(this._repository);

  Future<Producto> call(int id) {
    return _repository.eliminar(id);
  }
}
