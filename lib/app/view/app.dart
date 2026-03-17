import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/app/app_config.dart';
import 'package:my_app/core/l10n/locale_controller.dart';
import 'package:my_app/core/l10n/strings.g.dart';
import 'package:my_app/core/routes/app_router.dart';

/// Root app widget.
class App extends StatefulWidget {
  const App({
    required this.appConfig,
    super.key,
  });

  final AppConfig appConfig;

  /// Maximum text scale factor to prevent UI overflow.
  static const double maxTextScaleFactor = 1.4;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router;
  late final FirebaseAnalytics _analytics;

  @override
  void initState() {
    super.initState();
    _analytics = FirebaseAnalytics.instance;
    _router = buildRouter(analytics: _analytics);

    // TODO: Add post-frame auth check if needed:
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   context.read<AuthBloc>().add(AuthCheckSession());
    // });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: setDeviceLocale(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return TranslationProvider(
          child: Builder(
            builder: (context) {
              final mediaQuery = MediaQuery.of(context);
              final currentScale = mediaQuery.textScaler.scale(1);
              final clampedScale = currentScale.clamp(
                0.0,
                App.maxTextScaleFactor,
              );

              return MediaQuery(
                data: mediaQuery.copyWith(
                  textScaler: TextScaler.linear(clampedScale),
                ),
                child: MaterialApp.router(
                  routerConfig: _router,
                  debugShowCheckedModeBanner: widget.appConfig.isDev,
                  theme: ThemeData(useMaterial3: true),
                  supportedLocales: const [
                    Locale('en', ''),
                    Locale('zh', ''),
                  ],
                  localizationsDelegates: const [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
