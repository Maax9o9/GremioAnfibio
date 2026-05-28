import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Core/constants/api_constants.dart';
import '../../domain/entities/anfibio_entity.dart';
import '../../domain/entities/publications_entity.dart';
import '../providers/publications_provider.dart';
import '../widgets/publications_widget.dart';

class PublicationsPage extends StatefulWidget {
  const PublicationsPage({super.key});

  @override
  State<PublicationsPage> createState() => _PublicationsPageState();
}

class _PublicationsPageState extends State<PublicationsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<PublicationsProvider>();
      provider.loadPosts();
      provider.loadAnfibios();
    });
  }

  Widget _buildAnfibioPreview(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        height: 140,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        errorBuilder: (context, error, stackTrace) {
          return const Text('No se pudo cargar la imagen');
        },
      ),
    );
  }

  Future<void> _showPostDialog({PublicationsEntity? post}) async {
    final tituloController = TextEditingController(text: post?.titulo ?? '');
    final descripcionController =
        TextEditingController(text: post?.descripcion ?? '');

    final provider = context.read<PublicationsProvider>();
    final anfibios = provider.anfibios;

    AnfibioEntity? selectedAnfibio = anfibios
        .where((item) => item.imagenUrl == post?.imagenUrl)
        .cast<AnfibioEntity?>()
        .firstWhere((item) => item != null, orElse: () => null);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title:
                  Text(post == null ? 'Nueva publicacion' : 'Editar publicacion'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: tituloController,
                    decoration: const InputDecoration(labelText: 'Titulo'),
                  ),
                  TextField(
                    controller: descripcionController,
                    decoration: const InputDecoration(labelText: 'Descripcion'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<AnfibioEntity>(
                    value: selectedAnfibio,
                    items: anfibios
                        .map(
                          (anfibio) => DropdownMenuItem<AnfibioEntity>(
                            value: anfibio,
                            child: Text(anfibio.nombre),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedAnfibio = value;
                      });
                    },
                    decoration:
                        const InputDecoration(labelText: 'Imagen de anfibio'),
                  ),
                  const SizedBox(height: 12),
                  if (selectedAnfibio != null)
                    _buildAnfibioPreview(
                      '${ApiConstants.baseUrl}${selectedAnfibio!.imagenUrl}',
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirmed == true && mounted) {
      final entity = PublicationsEntity(
        id: post?.id,
        titulo: tituloController.text.trim(),
        descripcion: descripcionController.text.trim().isEmpty
            ? null
            : descripcionController.text.trim(),
        imagenUrl: selectedAnfibio?.imagenUrl,
      );

      if (post == null) {
        await provider.createPost(entity);
      } else {
        await provider.updatePost(entity);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Publicaciones'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<PublicationsProvider>().loadPosts();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPostDialog(),
        child: const Icon(Icons.add),
      ),
      body: Consumer<PublicationsProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Text(
                provider.errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (provider.posts.isEmpty) {
            return const Center(child: Text('Sin publicaciones'));
          }

          final posts = provider.posts.reversed.toList();

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return PublicationsWidget(
                post: post,
                onEdit: () => _showPostDialog(post: post),
                onDelete: () {
                  if (post.id != null) {
                    context.read<PublicationsProvider>().deletePost(post.id!);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
