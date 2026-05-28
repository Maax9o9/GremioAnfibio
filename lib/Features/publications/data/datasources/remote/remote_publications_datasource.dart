import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../Core/constants/api_constants.dart';
import '../../models/anfibio_model.dart';
import '../../models/publications_model.dart';

abstract class RemotePublicationsDataSource {
  Future<List<PublicationsModel>> getPosts();
  Future<List<AnfibioModel>> getAnfibios();
  Future<PublicationsModel> createPost(PublicationsModel post);
  Future<PublicationsModel> updatePost(PublicationsModel post);
  Future<void> deletePost(int postId);
}

class RemotePublicationsDataSourceImpl implements RemotePublicationsDataSource {
  final http.Client client;

  RemotePublicationsDataSourceImpl({required this.client});

  @override
  Future<List<PublicationsModel>> getPosts() async {
    final response = await client.get(ApiConstants.uri('/posts/'));

    if (response.statusCode == 200) {
      final jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => PublicationsModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Error al cargar publicaciones');
  }

  @override
  Future<List<AnfibioModel>> getAnfibios() async {
    final response = await client.get(ApiConstants.uri('/anfibios/'));

    if (response.statusCode == 200) {
      final jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => AnfibioModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Error al cargar anfibios');
  }

  @override
  Future<PublicationsModel> createPost(PublicationsModel post) async {
    final response = await client.post(
      ApiConstants.uri('/posts/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'titulo': post.titulo,
        'descripcion': post.descripcion,
        'imagen_url': post.imagenUrl,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PublicationsModel.fromJson(json);
    }

    throw Exception('Error al crear publicacion');
  }

  @override
  Future<PublicationsModel> updatePost(PublicationsModel post) async {
    if (post.id == null) {
      throw Exception('El post debe tener id para actualizar');
    }

    final response = await client.put(
      ApiConstants.uri('/posts/${post.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'titulo': post.titulo,
        'descripcion': post.descripcion,
        'imagen_url': post.imagenUrl,
      }),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PublicationsModel.fromJson(json);
    }

    if (response.statusCode == 404) {
      throw Exception('Publicacion no encontrada');
    }

    throw Exception('Error al actualizar publicacion');
  }

  @override
  Future<void> deletePost(int postId) async {
    final response = await client.delete(
      ApiConstants.uri('/posts/$postId'),
    );

    if (response.statusCode == 200) {
      return;
    }

    if (response.statusCode == 404) {
      throw Exception('Publicacion no encontrada');
    }

    throw Exception('Error al eliminar publicacion');
  }
}
