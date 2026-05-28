import '../entities/anfibio_entity.dart';
import '../entities/publications_entity.dart';
import '../repositories/publications_repository.dart';

class PublicationsUseCase {
  final PublicationsRepository repository;

  PublicationsUseCase(this.repository);

  Future<List<PublicationsEntity>> getPosts() {
    return repository.getPosts();
  }

  Future<List<AnfibioEntity>> getAnfibios() {
    return repository.getAnfibios();
  }

  Future<PublicationsEntity> createPost(PublicationsEntity post) {
    return repository.createPost(post);
  }

  Future<PublicationsEntity> updatePost(PublicationsEntity post) {
    return repository.updatePost(post);
  }

  Future<void> deletePost(int postId) {
    return repository.deletePost(postId);
  }
}
