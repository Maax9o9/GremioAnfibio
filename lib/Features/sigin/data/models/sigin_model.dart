import '../../domain/entities/sigin_entity.dart';

class SiginModel extends SiginEntity {
  const SiginModel({
    super.id,
    required super.email,
    required super.isActive,
  });

  factory SiginModel.fromJson(Map<String, dynamic> json) {
    return SiginModel(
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

