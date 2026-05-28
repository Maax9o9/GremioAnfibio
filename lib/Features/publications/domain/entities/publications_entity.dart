class PublicationsEntity {
  final int? id;
  final String titulo;
  final String? descripcion;
  final String? imagenUrl;

  const PublicationsEntity({
    this.id,
    required this.titulo,
    this.descripcion,
    this.imagenUrl,
  });
}

