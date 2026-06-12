import 'package:flutter/foundation.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';

/// ViewModel de autenticación (MVVM).
/// Gestiona el estado de login/logout y notifica a la UI.
class AuthViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final AuthRepository _authRepository;

  AuthViewModel({
    required LoginUseCase loginUseCase,
    required AuthRepository authRepository,
  })  : _loginUseCase = loginUseCase,
        _authRepository = authRepository;

  // ── Estado ──────────────────────────────────────────────────
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  Usuario? _usuario;
  Usuario? get usuario => _usuario;

  String? _token;
  String? get token => _token;

  // ── Acciones ────────────────────────────────────────────────

  /// Verifica si existe un token almacenado (auto-login).
  Future<void> checkAuth() async {
    final storedToken = await _authRepository.getStoredToken();
    if (storedToken != null && storedToken.isNotEmpty) {
      _token = storedToken;
      _isAuthenticated = true;
    }
    notifyListeners();
  }

  /// Inicia sesión con credenciales.
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _loginUseCase(username, password);
      _token = result.token;
      _usuario = result.usuario;
      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } on AuthFailure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } on NetworkFailure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } on Failure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Error inesperado: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Cierra sesión.
  Future<void> logout() async {
    await _authRepository.logout();
    _token = null;
    _usuario = null;
    _isAuthenticated = false;
    _errorMessage = null;
    notifyListeners();
  }

  /// Limpia el mensaje de error.
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
