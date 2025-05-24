import 'package:go_router/go_router.dart';
import '../screens/album_list_screen.dart';
import '../screens/album_detail_screen.dart';

class AppRouter {
  static const String albumList = '/';
  static const String albumDetails = '/album/:id';

  final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: albumList,
        builder: (context, state) => const AlbumListScreen(),
      ),
      GoRoute(
        path: albumDetails,
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return AlbumDetailScreen(albumId: id);
        },
      ),
    ],
  );
}