import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/remote/remote_login_datasource.dart';

class LoginRepositoryImpl implements LoginRepository {
  final RemoteLoginDataSource remoteDataSource;

  LoginRepositoryImpl(this.remoteDataSource);

  @override
  Future<AuthEntity> login({
    required String email,
    required String password,
  }) {
    return remoteDataSource.login(email: email, password: password);
  }
}

