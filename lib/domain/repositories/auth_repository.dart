import '../entities/usuario.dart';

/// Contrato abstracto del repositorio de autenticación.
abstract class AuthRepository {
  /// Inicia sesión con [username] y [password].
  /// Retorna el token de acceso y los datos del usuario.
  Future<({String token, Usuario usuario})> login(
    String username,
    String password,
  );

  /// Cierra sesión eliminando el token almacenado.
  Future<void> logout();

  /// Recupera el token almacenado localmente, si existe.
  Future<String?> getStoredToken();
}
