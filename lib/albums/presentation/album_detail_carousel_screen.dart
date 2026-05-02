import 'package:flutter/material.dart';
import 'package:hello_world/albums/data/album_repository.dart';
import 'package:hello_world/songs/data/song_repository.dart';

class AlbumDetailCarouselScreen extends StatelessWidget {
  final String albumId;

  const AlbumDetailCarouselScreen({super.key, required this.albumId});

  @override
  Widget build(BuildContext context) {
    
    final album = AlbumRepository().getAlbums().firstWhere((a) => a.id == albumId);
    final songs = SongsRepository().getSongsByAlbumId(albumId);

  
    final String seed = album.artist.replaceAll(' ', '-').replaceAll('/', '-');
    final List<String> artistPhotos = [
      'https://picsum.photos/seed/${seed}1/400/250',
      'https://picsum.photos/seed/${seed}2/400/250',
      'https://picsum.photos/seed/${seed}3/400/250',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(album.artist),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 250, 
            child: PageView.builder(
              itemCount: artistPhotos.length,
              itemBuilder: (context, index) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      artistPhotos[index],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported, size: 50),
                      ),
                    ),
                    
                    Positioned(
                      bottom: 8,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: Colors.black54,
                        child: Text(
                          'Photo ${index + 1}',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

         
          Container(
            padding: const EdgeInsets.all(16.0),
            alignment: Alignment.center,
            color: Colors.indigo[50], 
            child: Text(
              '${album.title} - Tracklist',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: songs.length,
              itemBuilder: (context, index) {
                final song = songs[index];
                return ListTile(
                  leading: Text(
                    '${index + 1}', 
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  title: Text(song.title),
                  trailing: Text(song.duration),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}