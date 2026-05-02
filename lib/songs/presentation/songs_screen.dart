import 'package:flutter/material.dart';
import 'package:hello_world/songs/domain/song.dart';
import 'package:hello_world/songs/data/song_repository.dart';

class SongsScreen extends StatelessWidget {
  final String albumId;

  const SongsScreen({super.key, required this.albumId});

  @override
  Widget build(BuildContext context) {
    final List<Song> songs = SongsRepository().getSongsByAlbumId(albumId);

    return Scaffold(
      appBar: AppBar(title: Text('Tracklist')),
      body: _ListView(songs: songs),
    );
  }
}

class _ListView extends StatelessWidget {
  final List<Song> songs;

  const _ListView({required this.songs});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: songs.length,
      itemBuilder: (context, index) {
        return _ListItem(song: songs[index]);
       },
     );
  }
}

class _ListItem extends StatelessWidget {

  final Song song;

  const _ListItem({
    required this.song,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(song.title),
        subtitle: Text(song.artist),
        trailing: Text(song.duration),
        leading: Icon(Icons.music_note),
    ));
  }
}
