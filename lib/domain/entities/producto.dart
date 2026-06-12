/// Entidad de dominio Producto.
/// Representa un producto del sistema sin dependencias externas.
class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final String categoria;
  final double precio;
  final int stock;
  final bool activo;
  final DateTime? creadoEn;
  final DateTime? actualizadoEn;

  const Producto({
    this.id,
    required this.nombre,
    this.descripcion = '',
    required this.categoria,
    required this.precio,
    required this.stock,
    this.activo = true,
    this.creadoEn,
    this.actualizadoEn,
  });

  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    String? categoria,
    double? precio,
    int? stock,
    bool? activo,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      categoria: categoria ?? this.categoria,
      precio: precio ?? this.precio,
      stock: stock ?? this.stock,
      activo: activo ?? this.activo,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }
}
