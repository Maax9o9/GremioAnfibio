import '../../domain/entities/auth_entity.dart';

class LoginModel extends AuthEntity {
  const LoginModel({
    super.id,
    required super.email,
    required super.isActive,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      id: json['id'] as int?,
      email: json['email'] as String,
      isActive: json['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'is_active': isActive,
    };
  }
}

