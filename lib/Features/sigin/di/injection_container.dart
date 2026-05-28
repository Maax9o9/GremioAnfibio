import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../data/datasources/remote/remote_sigin_datasource.dart';
import '../data/repositories_impl/sigin_repository_impl.dart';
import '../domain/usecases/sigin_usecase.dart';
import '../presentation/providers/sigin_provider.dart';

class SiginInjectionContainer {
  static ChangeNotifierProvider<SiginProvider> provider() {
    final client = http.Client();
    final remote = RemoteSiginDataSourceImpl(client: client);
    final repository = SiginRepositoryImpl(remote);
    final useCase = SiginUseCase(repository);

    return ChangeNotifierProvider<SiginProvider>(
      create: (_) => SiginProvider(useCase: useCase),
    );
  }
}
