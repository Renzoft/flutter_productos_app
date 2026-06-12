import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';

/// Caso de uso: Crear un producto nuevo.
class CreateProductoUseCase {
  final ProductoRepository _repository;

  const CreateProductoUseCase(this._repository);

  Future<Producto> call(Map<String, dynamic> data) {
    return _repository.crear(data);
  }
}
