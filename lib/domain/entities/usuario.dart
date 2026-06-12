/// Entidad de dominio Usuario.
class Usuario {
  final int id;
  final String username;
  final String nombre;
  final String rol;
  final bool activo;
  final DateTime? creadoEn;

  const Usuario({
    required this.id,
    required this.username,
    required this.nombre,
    required this.rol,
    this.activo = true,
    this.creadoEn,
  });
}
