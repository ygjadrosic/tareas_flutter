import 'package:hello_world/songs/domain/song.dart';

class SongsRepository {
  final List<Song> _songs = [
    
    Song(id: '1', albumId: '1', title: 'Come Together', artist: 'The Beatles', duration: '4:19'),
    Song(id: '2', albumId: '1', title: 'Something', artist: 'The Beatles', duration: '3:03'),
    Song(id: '3', albumId: '1', title: 'Maxwell\'s Silver Hammer', artist: 'The Beatles', duration: '3:27'),

    Song(id: '4', albumId: '2', title: 'Wanna Be Startin\' Somethin\'', artist: 'Michael Jackson', duration: '6:03'),
    Song(id: '5', albumId: '2', title: 'Thriller', artist: 'Michael Jackson', duration: '5:57'),
    Song(id: '6', albumId: '2', title: 'Beat It', artist: 'Michael Jackson', duration: '4:18'),

    Song(id: '7', albumId: '3', title: 'Hells Bells', artist: 'AC/DC', duration: '5:12'),
    Song(id: '8', albumId: '3', title: 'Shoot to Thrill', artist: 'AC/DC', duration: '5:17'),
    Song(id: '9', albumId: '3', title: 'Back in Black', artist: 'AC/DC', duration: '4:15'),

    Song(id: '10', albumId: '4', title: 'Dreams', artist: 'Fleetwood Mac', duration: '4:17'),
    Song(id: '11', albumId: '4', title: 'Go Your Own Way', artist: 'Fleetwood Mac', duration: '3:38'),
    Song(id: '12', albumId: '4', title: 'The Chain', artist: 'Fleetwood Mac', duration: '4:30'),

    Song(id: '13', albumId: '5', title: 'Speak to Me', artist: 'Pink Floyd', duration: '1:30'),
    Song(id: '14', albumId: '5', title: 'Breathe', artist: 'Pink Floyd', duration: '2:43'),
    Song(id: '15', albumId: '5', title: 'Time', artist: 'Pink Floyd', duration: '6:53'),

    Song(id: '16', albumId: '6', title: 'In the Flesh?', artist: 'Pink Floyd', duration: '3:16'),
    Song(id: '17', albumId: '6', title: 'The Thin Ice', artist: 'Pink Floyd', duration: '2:27'),
    Song(id: '18', albumId: '6', title: 'Another Brick in the Wall, Pt. 1', artist: 'Pink Floyd', duration: '3:21'),

    Song(id: '19', albumId: '7', title: 'Hotel California', artist: 'Eagles', duration: '6:30'),
    Song(id: '20', albumId: '7', title: 'New Kid in Town', artist: 'Eagles', duration: '5:04'),
    Song(id: '21', albumId: '7', title: 'Life in the Fast Lane', artist: 'Eagles', duration: '4:46'),

    Song(id: '22', albumId: '8', title: 'Black Dog', artist: 'Led Zeppelin', duration: '4:55'),
    Song(id: '23', albumId: '8', title: 'Rock and Roll', artist: 'Led Zeppelin', duration: '3:40'),
    Song(id: '24', albumId: '8', title: 'Stairway to Heaven', artist: 'Led Zeppelin', duration: '8:02'),

    Song (id: '28', albumId: '9', title: 'Let It Be', artist: 'The Beatles', duration: '4:03'),
    Song (id: '29', albumId: '9', title: 'Hey Jude', artist: 'The Beatles', duration: '7:11'),
    Song (id: '30', albumId: '9', title: 'Yesterday', artist: 'The Beatles', duration: '2:05'),

    Song (id: '31', albumId: '10', title: 'Thunder Road', artist: 'Bruce Springsteen', duration: '4:48'),
    Song (id: '32', albumId: '10', title: 'Night', artist: 'Bruce Springsteen', duration: '3:01'),
    Song (id: '33', albumId: '10', title: 'She\'s the one', artist: 'Bruce Springsteen', duration: '4:29'),

    
  ];

  
  List<Song> getSongsByAlbumId(String albumId) {
    return _songs.where((song) => song.albumId == albumId).toList();
  }
}