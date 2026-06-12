import 'usuario_model.dart';

/// Modelo de datos para la respuesta de login.
class LoginResponseModel {
  final String accessToken;
  final String tokenType;
  final UsuarioModel usuario;

  const LoginResponseModel({
    required this.accessToken,
    required this.tokenType,
    required this.usuario,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['access_token'] as String,
      tokenType: json['token_type'] as String? ?? 'Bearer',
      usuario: UsuarioModel.fromJson(json['usuario'] as Map<String, dynamic>),
    );
  }
}
