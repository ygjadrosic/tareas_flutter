import 'package:flutter/material.dart';
import 'package:hello_world/albums/data/album_repository.dart';
import 'package:hello_world/albums/domain/album.dart';
import 'package:go_router/go_router.dart';

class AlbumsScreen extends StatelessWidget {
  const AlbumsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Albums list')),
      body: _ListView(albums: AlbumRepository().getAlbums()),
    );
  }
}

class _ListView extends StatelessWidget {
  final List<Album> albums;

  const _ListView({required this.albums});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: albums.length,
      itemBuilder: (context, index) {
        return _ListItem(album: albums[index]);
      },
    );
  }
}

class _ListItem extends StatelessWidget {
  final Album album;

  const _ListItem({required this.album});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(album.title),
        subtitle: Text(album.artist),
        trailing: const Icon(Icons.arrow_forward_ios),
        leading: SizedBox(
          width: 50,
          height: 50,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              album.coverUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: const Icon(Icons.music_note, color: Colors.grey),
              ),
            ),
          ),
        ),
        onTap: () => context.push('/album-detail/${album.id}'),
      ),
    );
  }
}
