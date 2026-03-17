import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

/// App environment.
enum AppEnv {
  /// Development environment.
  dev,

  /// Production environment.
  prod,
}

/// Centralized app configuration for environment-specific values.
class AppConfig {
  const AppConfig({
    required this.env,
    required this.firebaseOptions,
  });

  /// Whether the current flavor is dev.
  static const isDevFlavor = appFlavor == 'dev';

  /// Whether the current flavor is prod.
  static const isProdFlavor = appFlavor == 'prod';

  /// Current environment.
  final AppEnv env;

  /// Firebase options for the current environment.
  final FirebaseOptions firebaseOptions;

  /// Whether the app is in development mode.
  bool get isDev => env == AppEnv.dev;

  /// Whether the app is in production mode.
  bool get isProd => env == AppEnv.prod;

  // TODO: Add environment-specific values here, e.g.:
  // String get someServiceUrl => switch (env) {
  //   AppEnv.dev => 'https://dev.example.com',
  //   AppEnv.prod => 'https://prod.example.com',
  // };
}
