import 'package:flutter/foundation.dart';

import '../../domain/entities/anfibio_entity.dart';
import '../../domain/entities/publications_entity.dart';
import '../../domain/usecases/publications_usecase.dart';

class PublicationsProvider extends ChangeNotifier {
  final PublicationsUseCase useCase;

  PublicationsProvider({required this.useCase});

  bool isLoading = false;
  String? errorMessage;
  List<PublicationsEntity> posts = [];
  List<AnfibioEntity> anfibios = [];

  Future<void> loadPosts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      posts = await useCase.getPosts();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createPost(PublicationsEntity post) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final created = await useCase.createPost(post);
      posts = [...posts, created];
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updatePost(PublicationsEntity post) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final updated = await useCase.updatePost(post);
      posts = posts
          .map((item) => item.id == updated.id ? updated : item)
          .toList();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deletePost(int postId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await useCase.deletePost(postId);
      posts = posts.where((item) => item.id != postId).toList();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAnfibios() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      anfibios = await useCase.getAnfibios();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
