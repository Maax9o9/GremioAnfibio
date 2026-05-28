class AnfibioEntity {
  final String nombre;
  final String imagenUrl;
  final String? descripcion;

  const AnfibioEntity({
    required this.nombre,
    required this.imagenUrl,
    this.descripcion,
  });
}

