import '../entities/auth_entity.dart';
import '../repositories/login_repository.dart';

class LoginUseCase {
  final LoginRepository repository;

  LoginUseCase(this.repository);

  Future<AuthEntity> call({
    required String email,
    required String password,
  }) {
    return repository.login(email: email, password: password);
  }
}

