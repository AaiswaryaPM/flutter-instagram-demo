import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/router/app_router.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

void main() {
  final AuthRepository authRepository = AuthRepositoryImpl(
    AuthRemoteDataSourceImpl(),
  );
  final authBloc = AuthBloc(authRepository);
  final router = createAppRouter(authBloc);

  runApp(
    DemoApp(
      authBloc: authBloc,
      router: router,
    ),
  );
}

class DemoApp extends StatelessWidget {
  const DemoApp({
    super.key,
    required this.authBloc,
    required this.router,
  });

  final AuthBloc authBloc;
  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>.value(
      value: authBloc,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Demo',
        routerConfig: router,
      ),
    );
  }
}