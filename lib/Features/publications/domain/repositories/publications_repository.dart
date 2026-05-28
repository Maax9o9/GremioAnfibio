import '../entities/anfibio_entity.dart';
import '../entities/publications_entity.dart';

abstract class PublicationsRepository {
  Future<List<AnfibioEntity>> getAnfibios();
  Future<List<PublicationsEntity>> getPosts();
  Future<PublicationsEntity> createPost(PublicationsEntity post);
  Future<PublicationsEntity> updatePost(PublicationsEntity post);
  Future<void> deletePost(int postId);
}
