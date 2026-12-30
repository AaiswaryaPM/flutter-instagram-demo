import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/auth_error_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/feed/home_page.dart';

// Turns this class into a Listenable that GoRouter can watch.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();   // Triggers an initial check as soon as the router boots up.
    _subscription = stream.asBroadcastStream().listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
// Creating the Router
GoRouter createAppRouter(AuthBloc authBloc) {
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (contex, state) {
      final status = authBloc.state.status;
      final location = state.matchedLocation;

      final isLoginRoute = location == '/login';
      final isErrorRoute = location == '/error';

      // User logged in
      if (status == AuthStatus.authenticated) {
        return isLoginRoute || isErrorRoute ? '/home' : null;
      }

      // Login failed
      if (status == AuthStatus.failure) {
        return isErrorRoute ? null : '/error';
      }

      // initial or loading : stay on login while authenticating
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
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}