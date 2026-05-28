import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../data/datasources/remote/remote_login_datasource.dart';
import '../data/repositories_impl/login_repository_impl.dart';
import '../domain/usecases/login_usecase.dart';
import '../presentation/providers/login_provider.dart';

class LoginInjectionContainer {
  static ChangeNotifierProvider<LoginProvider> provider() {
    final client = http.Client();
    final remote = RemoteLoginDataSourceImpl(client: client);
    final repository = LoginRepositoryImpl(remote);
    final useCase = LoginUseCase(repository);

    return ChangeNotifierProvider<LoginProvider>(
      create: (_) => LoginProvider(useCase: useCase),
    );
  }
}
