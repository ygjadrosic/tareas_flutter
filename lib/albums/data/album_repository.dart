import 'package:hello_world/albums/domain/album.dart';

class AlbumRepository {
  final List<Album> _albums = [
    Album(
      id: '1',
      title: 'Abbey Road',
      artist: 'The Beatles',
      year: 1969,
      coverUrl: 'https://ichef.bbci.co.uk/ace/standard/976/cpsprodpb/3970/production/_108240741_beatles-abbeyroad-square-reuters-applecorps.jpg',
    ),
    Album(
      id: '2',
      title: 'Thriller',
      artist: 'Michael Jackson',
      year: 1982,
      coverUrl: 'https://upload.wikimedia.org/wikipedia/en/5/55/Michael_Jackson_-_Thriller.png',
    ),
    Album(
      id: '3',
      title: 'Back in Black',
      artist: 'AC/DC',
      year: 1980,
      coverUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/ACDC_Back_in_Black_cover.svg/960px-ACDC_Back_in_Black_cover.svg.png',
    ),
    Album(
      id: '4',
      title: 'Rumours',
      artist: 'Fleetwood Mac',
      year: 1977,
      coverUrl: 'https://upload.wikimedia.org/wikipedia/en/f/fb/FMacRumours.PNG',
    ),
    Album(
      id: '5',
      title: 'Dark Side of the Moon',
      artist: 'Pink Floyd',
      year: 1973,
      coverUrl: 'https://musica.nexos.com.mx/wp-content/uploads/2023/04/ds.jpg',
    ),
    Album(
      id: '6',
      title: 'The Wall',
      artist: 'Pink Floyd',
      year: 1979,
      coverUrl: 'https://i.scdn.co/image/ab67616d0000b273b694e89ba937dd2631ff584c',
    ),
    Album(
      id: '7',
      title: 'Hotel California',
      artist: 'Eagles',
      year: 1976,
      coverUrl: 'https://upload.wikimedia.org/wikipedia/en/4/49/Hotelcalifornia.jpg',
    ),
    Album(
      id: '8',
      title: 'Led Zeppelin IV',
      artist: 'Led Zeppelin',
      year: 1971,
      coverUrl: 'https://images.fineartamerica.com/images/artworkimages/mediumlarge/3/led-zeppelin-iv-tribute-robert-vanderwal.jpg',
    ),
    Album(
      id: '9',
      title: 'Sgt. Pepper\'s Lonely Hearts Club Band',
      artist: 'The Beatles',
      year: 1967,
      coverUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQfZ1pXmmf-BhcSCwaI5cAz-iOjjChRwcyEBw&s',
    ),
    Album(
      id: '10',
      title: 'Born to Run',
      artist: 'Bruce Springsteen',
      year: 1975,
      coverUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/7/7a/Born_to_Run_%28Front_Cover%29.jpg/250px-Born_to_Run_%28Front_Cover%29.jpg',
    )

  ];

  List<Album> getAlbums() {
    return _albums;
  }

  Album getAlbumById(String id) {
    return _albums.firstWhere((album) => album.id == id, orElse: () => throw Exception('Album not found'));
  }
}