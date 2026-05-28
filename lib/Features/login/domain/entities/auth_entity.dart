class AuthEntity {
  final int? id;
  final String email;
  final bool isActive;

  const AuthEntity({
    this.id,
    required this.email,
    required this.isActive,
  });
}

