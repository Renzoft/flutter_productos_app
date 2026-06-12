import '../../domain/entities/producto.dart';

/// Modelo de datos (DTO) para Producto.
/// Se encarga de la serialización/deserialización JSON.
class ProductoModel {
  final int? id;
  final String nombre;
  final String descripcion;
  final String categoria;
  final double precio;
  final int stock;
  final bool activo;
  final DateTime? creadoEn;
  final DateTime? actualizadoEn;

  const ProductoModel({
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

  /// Crea un [ProductoModel] a partir de un mapa JSON del backend.
  factory ProductoModel.fromJson(Map<String, dynamic> json) {
    return ProductoModel(
      id: json['id'] as int?,
      nombre: json['nombre'] as String? ?? '',
      descripcion: json['descripcion'] as String? ?? '',
      categoria: json['categoria'] as String? ?? '',
      precio: (json['precio'] as num?)?.toDouble() ?? 0.0,
      stock: json['stock'] as int? ?? 0,
      activo: json['activo'] as bool? ?? true,
      creadoEn: json['creado_en'] != null
          ? DateTime.tryParse(json['creado_en'] as String)
          : null,
      actualizadoEn: json['actualizado_en'] != null
          ? DateTime.tryParse(json['actualizado_en'] as String)
          : null,
    );
  }

  /// Convierte a un mapa JSON para enviar al backend.
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'categoria': categoria,
      'precio': precio,
      'stock': stock,
    };
  }

  /// Convierte este DTO a una entidad de dominio [Producto].
  Producto toEntity() {
    return Producto(
      id: id,
      nombre: nombre,
      descripcion: descripcion,
      categoria: categoria,
      precio: precio,
      stock: stock,
      activo: activo,
      creadoEn: creadoEn,
      actualizadoEn: actualizadoEn,
    );
  }
}
