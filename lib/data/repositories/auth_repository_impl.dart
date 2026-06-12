import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/api_constants.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/api_service.dart';
import '../models/login_response_model.dart';

/// Implementación concreta del repositorio de autenticación.
class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;
  static const _tokenKey = 'jwt_token';

  const AuthRepositoryImpl(this._apiService);

  @override
  Future<({String token, Usuario usuario})> login(
    String username,
    String password,
  ) async {
    final response = await _apiService.post(
      ApiConstants.login,
      body: {'username': username, 'password': password},
    );

    final data = response['data'] as Map<String, dynamic>;
    final loginResponse = LoginResponseModel.fromJson(data);

    // Guardar token localmente.
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, loginResponse.accessToken);

    return (
      token: loginResponse.accessToken,
      usuario: loginResponse.usuario.toEntity(),
    );
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  @override
  Future<String?> getStoredToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }
}
