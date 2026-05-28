import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../data/datasources/remote/remote_publications_datasource.dart';
import '../data/repositories_impl/publications_repository_impl.dart';
import '../domain/usecases/publications_usecase.dart';
import '../presentation/providers/publications_provider.dart';

class PublicationsInjectionContainer {
  static ChangeNotifierProvider<PublicationsProvider> provider() {
    final client = http.Client();
    final remote = RemotePublicationsDataSourceImpl(client: client);
    final repository = PublicationsRepositoryImpl(remote);
    final useCase = PublicationsUseCase(repository);

    return ChangeNotifierProvider<PublicationsProvider>(
      create: (_) => PublicationsProvider(useCase: useCase),
    );
  }
}
