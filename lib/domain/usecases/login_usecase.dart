import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';

/// Caso de uso: Iniciar sesión.
class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  Future<({String token, Usuario usuario})> call(
    String username,
    String password,
  ) {
    return _repository.login(username, password);
  }
}
