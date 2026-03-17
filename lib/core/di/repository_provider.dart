import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/http_service/api/app_api.dart';
import 'package:my_app/core/http_service/dio_http_service.dart';

/// Wraps the app with DI providers for services, repositories, and BLoCs.
///
/// Hierarchy: DioHttpService → AppApi → Repositories → BLoCs
class RepositoryScope extends StatelessWidget {
  const RepositoryScope({
    required this.dioHttpService,
    required this.child,
    super.key,
  });

  final DioHttpService dioHttpService;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<DioHttpService>(
          create: (_) => dioHttpService,
        ),
        RepositoryProvider<AppApi>(
          create: (ctx) => AppApi(ctx.read<DioHttpService>().client),
        ),

        // TODO: Add your repositories here, e.g.:
        // RepositoryProvider<AuthRepository>(
        //   create: (ctx) => AuthRepository(ctx.read<AppApi>()),
        //   dispose: (repo) => repo.dispose(),
        // ),
      ],
      child: MultiBlocProvider(
        providers: [
          // TODO: Add your global BLoCs here, e.g.:
          // BlocProvider<AuthenticationBloc>(
          //   lazy: false,
          //   create: (ctx) => AuthenticationBloc(
          //     authRepository: ctx.read<AuthRepository>(),
          //   )..add(AuthSubscriptionRequested()),
          // ),
        ],
        child: child,
      ),
    );
  }
}
