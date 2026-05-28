import '../../domain/entities/publications_entity.dart';
import '../../domain/entities/anfibio_entity.dart';
import '../../domain/repositories/publications_repository.dart';
import '../datasources/remote/remote_publications_datasource.dart';
import '../models/publications_model.dart';

class PublicationsRepositoryImpl implements PublicationsRepository {
  final RemotePublicationsDataSource remoteDataSource;

  PublicationsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<PublicationsEntity>> getPosts() {
    return remoteDataSource.getPosts();
  }

  @override
  Future<List<AnfibioEntity>> getAnfibios() {
    return remoteDataSource.getAnfibios();
  }

  @override
  Future<PublicationsEntity> createPost(PublicationsEntity post) {
    return remoteDataSource.createPost(
      PublicationsModel(
        id: post.id,
        titulo: post.titulo,
        descripcion: post.descripcion,
        imagenUrl: post.imagenUrl,
      ),
    );
  }

  @override
  Future<PublicationsEntity> updatePost(PublicationsEntity post) {
    return remoteDataSource.updatePost(
      PublicationsModel(
        id: post.id,
        titulo: post.titulo,
        descripcion: post.descripcion,
        imagenUrl: post.imagenUrl,
      ),
    );
  }

  @override
  Future<void> deletePost(int postId) {
    return remoteDataSource.deletePost(postId);
  }
}
