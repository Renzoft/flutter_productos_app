import '../../domain/entities/producto.dart';
import '../../domain/repositories/producto_repository.dart';

/// Caso de uso: Buscar productos por texto.
class SearchProductosUseCase {
  final ProductoRepository _repository;

  const SearchProductosUseCase(this._repository);

  Future<List<Producto>> call(String query) {
    return _repository.buscar(query);
  }
}
