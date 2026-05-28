import '../../domain/entities/sigin_entity.dart';
import '../../domain/repositories/sigin_repository.dart';
import '../datasources/remote/remote_sigin_datasource.dart';

class SiginRepositoryImpl implements SiginRepository {
  final RemoteSiginDataSource remoteDataSource;

  SiginRepositoryImpl(this.remoteDataSource);

  @override
  Future<SiginEntity> register({
    required String email,
    required String password,
  }) {
    return remoteDataSource.register(email: email, password: password);
  }
}

