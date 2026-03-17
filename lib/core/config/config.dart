import 'package:envied/envied.dart';

part 'config.g.dart';

@Envied(path: '.env', obfuscate: true)

/// [Config] holds environment-specific configuration values,
/// loaded from `.env` via code generation.
abstract class Config {
  /// API base URL loaded from the `API_BASE_URL` key in the `.env` file.
  @EnviedField(varName: 'API_BASE_URL')
  static final String apiBaseUrl = _Config.apiBaseUrl;
}
