import '../../domain/entities/anfibio_entity.dart';

class AnfibioModel extends AnfibioEntity {
  const AnfibioModel({
    required super.nombre,
    required super.imagenUrl,
    super.descripcion,
  });

  factory AnfibioModel.fromJson(Map<String, dynamic> json) {
    return AnfibioModel(
      nombre: json['nombre'] as String,
      imagenUrl: json['imagen_url'] as String,
      descripcion: json['descripcion'] as String?,
    );
  }
}

