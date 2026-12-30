import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/auth_error_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/feed/presentation/pages/home_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../widgets/coming_soon_page.dart';
import '../widgets/instagram_shell.dart';
import 'go_router_refresh_stream.dart';

GoRouter createAppRouter(AuthBloc authBloc) {
  final refreshStream = GoRouterRefreshStream(authBloc.stream);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: refreshStream,
    redirect: (context, state) {
      final status = authBloc.state.status;
      final location = state.matchedLocation;

      final isLoginRoute = location == '/login';
      final isErrorRoute = location == '/error';

      if (status == AuthStatus.authenticated) {
        return isLoginRoute || isErrorRoute ? '/home' : null;
      }

      if (status == AuthStatus.failure) {
        return isErrorRoute ? null : '/error';
      }

      if (status == AuthStatus.initial || status == AuthStatus.loading) {
        return isLoginRoute ? null : '/login';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/error',
        builder: (context, state) => const AuthErrorPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return InstagramShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                builder: (context, state) => const ComingSoonPage(title: 'Search'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reels',
                builder: (context, state) => const ComingSoonPage(title: 'Reels'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/activity',
                builder: (context, state) =>
                    const ComingSoonPage(title: 'Activity'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
