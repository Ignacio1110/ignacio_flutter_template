import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:my_app/app/app_config.dart';

/// Global logger instance used throughout the app.
final Logger logger = Logger('MyApp');

/// Log levels used for configuration.
enum LogLevel {
  /// All logs (DEBUG, INFO, WARNING, SEVERE)
  all,

  /// Information level logs
  info,

  /// Warning level logs
  warning,

  /// Only severe logs (errors)
  severe,
}

/// Initializes and configures the global logging system.
///
/// Call once during app startup in bootstrap.
void setupLogging({required LogLevel level}) {
  switch (level) {
    case LogLevel.all:
      Logger.root.level = Level.ALL;
    case LogLevel.info:
      Logger.root.level = Level.INFO;
    case LogLevel.warning:
      Logger.root.level = Level.WARNING;
    case LogLevel.severe:
      Logger.root.level = Level.SEVERE;
  }

  Logger.root.onRecord.listen((record) {
    final time = record.time.toIso8601String();
    final logLevel = record.level.name;
    final message = record.message;
    final loggerName = record.loggerName;

    if (kDebugMode) {
      // ignore: avoid_print
      print('[$time] [$logLevel] [$loggerName]: $message');
    }

    if (record.level >= Level.SEVERE) {
      FirebaseCrashlytics.instance.recordError(
        "${AppConfig.isDevFlavor ? 'Dev' : 'Prod'} ${record.error ?? message}",
        record.stackTrace ?? StackTrace.current,
        reason: message,
      );
    }
  });
}
