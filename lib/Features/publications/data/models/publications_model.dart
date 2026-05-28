import '../../domain/entities/publications_entity.dart';

class PublicationsModel extends PublicationsEntity {
  const PublicationsModel({
    super.id,
    required super.titulo,
    super.descripcion,
    super.imagenUrl,
  });

  factory PublicationsModel.fromJson(Map<String, dynamic> json) {
    return PublicationsModel(
      id: json['id'] as int?,
      titulo: json['titulo'] as String,
      descripcion: json['descripcion'] as String?,
      imagenUrl: json['imagen_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'imagen_url': imagenUrl,
    };
  }
}

