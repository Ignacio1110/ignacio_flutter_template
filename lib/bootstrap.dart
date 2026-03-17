import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:my_app/app/app_config.dart';
import 'package:my_app/core/di/repository_provider.dart';
import 'package:my_app/core/http_service/dio_http_service.dart';
import 'package:my_app/core/utils/logger.dart';

/// Observes all BLoC state changes and errors for debugging.
class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    logger.info('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    logger.severe('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

/// Bootstrap the app: initialize Firebase, logging, services, and DI.
Future<void> bootstrap(
  FutureOr<Widget> Function() builder, {
  required AppConfig appConfig,
}) async {
  final isDev = appConfig.isDev;
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Firebase
  await Firebase.initializeApp(options: appConfig.firebaseOptions);
  await FirebaseAnalytics.instance
      .setAnalyticsCollectionEnabled(!kDebugMode);
  await FirebaseCrashlytics.instance
      .setCrashlyticsCollectionEnabled(!kDebugMode);

  // Error handlers
  FlutterError.onError = (details) {
    logger.severe(details.exceptionAsString(), details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    logger.severe('PlatformDispatcher error: $error', stack);
    return true;
  };

  // Logging
  setupLogging(level: isDev ? LogLevel.all : LogLevel.severe);

  // BLoC observer
  Bloc.observer = const AppBlocObserver();

  // Services
  final dioHttpService = DioHttpService();
  await dioHttpService.init();

  runApp(
    RepositoryScope(
      dioHttpService: dioHttpService,
      child: await builder(),
    ),
  );
}
