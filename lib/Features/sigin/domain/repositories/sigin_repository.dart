import '../entities/sigin_entity.dart';

abstract class SiginRepository {
  Future<SiginEntity> register({
    required String email,
    required String password,
  });
}

