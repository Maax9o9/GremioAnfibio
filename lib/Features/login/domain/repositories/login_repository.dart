import '../entities/auth_entity.dart';

abstract class LoginRepository {
  Future<AuthEntity> login({
    required String email,
    required String password,
  });
}

