import '../entities/sigin_entity.dart';
import '../repositories/sigin_repository.dart';

class SiginUseCase {
  final SiginRepository repository;

  SiginUseCase(this.repository);

  Future<SiginEntity> call({
    required String email,
    required String password,
  }) {
    return repository.register(email: email, password: password);
  }
}

