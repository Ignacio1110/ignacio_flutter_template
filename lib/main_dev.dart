import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:my_app/app/app_config.dart';
import 'package:my_app/app/view/app.dart';
import 'package:my_app/bootstrap.dart';
import 'package:my_app/core/utils/logger.dart';

// TODO: Import your firebase_options_dev.dart after running flutterfire configure
// import 'package:my_app/firebase_options_dev.dart';

void main() {
  runZonedGuarded(
    () async {
      final appConfig = AppConfig(
        env: AppEnv.dev,
        // TODO: Replace with actual Firebase options
        firebaseOptions: throw UnimplementedError(
          'Run flutterfire configure and import firebase_options_dev.dart',
        ),
      );

      await bootstrap(
        () => App(appConfig: appConfig),
        appConfig: appConfig,
      );
    },
    (error, stack) {
      logger.info('Uncaught async error: $error', stack);
      if (kReleaseMode) {
        FirebaseCrashlytics.instance.recordError('Dev Mode: $error', stack);
      }
    },
  );
}
