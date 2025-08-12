import 'package:go_router/go_router.dart';

import '../../feature/favorite_news/presentation/favorite_news_screen.dart';
import '../../feature/news/data/models/news_model.dart';
import '../../feature/news/presentation/news_screen.dart';
import '../../feature/news/presentation/widgets/detail_screen.dart';
import '../../feature/root/root_screen.dart';

class AppRouter {
  static GoRouter router = GoRouter(routes: _routes, initialLocation: '/news');

  static final List<RouteBase> _routes = [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return RootScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/news',
              name: '/news',
              builder: (context, state) => NewsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              name: '/favorites',
              builder: (context, state) => FavoriteNewsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/detail',
      name: '/detail',
      builder:
          (context, state) => NewsDetailScreen(item: state.extra as NewsModel),
    ),
  ];
}
