import 'package:my_app/core/l10n/strings.g.dart';

/// Sets the app locale to the device locale.
Future<void> setDeviceLocale() async {
  await LocaleSettings.useDeviceLocale();
}
