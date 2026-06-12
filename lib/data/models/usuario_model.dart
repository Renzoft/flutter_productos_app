import '../../domain/entities/usuario.dart';

/// Modelo de datos (DTO) para Usuario.
class UsuarioModel {
  final int id;
  final String username;
  final String nombre;
  final String rol;
  final bool activo;
  final DateTime? creadoEn;

  const UsuarioModel({
    required this.id,
    required this.username,
    required this.nombre,
    required this.rol,
    this.activo = true,
    this.creadoEn,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id'] as int,
      username: json['username'] as String? ?? '',
      nombre: json['nombre'] as String? ?? '',
      rol: json['rol'] as String? ?? '',
      activo: json['activo'] as bool? ?? true,
      creadoEn: json['creado_en'] != null
          ? DateTime.tryParse(json['creado_en'] as String)
          : null,
    );
  }

  /// Convierte a entidad de dominio [Usuario].
  Usuario toEntity() {
    return Usuario(
      id: id,
      username: username,
      nombre: nombre,
      rol: rol,
      activo: activo,
      creadoEn: creadoEn,
    );
  }
}
