import 'package:go_router/go_router.dart';
import 'package:hello_world/albums/presentation/albums_screen.dart';
import 'package:hello_world/albums/presentation/album_detail_carousel_screen.dart';
import 'package:hello_world/login/presentation/login_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/albums',
      builder: (context, state) => const AlbumsScreen(),
    ),
    GoRoute(
      path: '/album-detail/:albumId',
      builder: (context, state) {
        final String id = state.pathParameters['albumId']!;
        return AlbumDetailCarouselScreen(albumId: id);
      }
    ),
  ],
);