import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';

/// Caso de uso: Obtener todos los productos.
class GetProductosUseCase {
  final ProductoRepository _repository;

  const GetProductosUseCase(this._repository);

  Future<List<Producto>> call() {
    return _repository.listar();
  }
}
