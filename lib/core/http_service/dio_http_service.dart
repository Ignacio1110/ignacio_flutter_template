import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:my_app/core/config/config.dart';
import 'package:my_app/core/http_service/secure_cookie_storage.dart';
import 'package:my_app/core/utils/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Singleton HTTP service built on Dio.
///
/// Call [init] once during app startup (in bootstrap).
/// Access the configured client via [client].
class DioHttpService {
  factory DioHttpService() => _instance;

  DioHttpService._internal();

  static final DioHttpService _instance = DioHttpService._internal();

  static const String _installIdKey = 'app_install_id';

  Dio? _dio;
  PersistCookieJar? _cookieJar;

  /// Get the Dio client (throws if not initialized).
  Dio get dio {
    if (_dio == null) {
      throw StateError('DioHttpService not initialized. Call init() first.');
    }
    return _dio!;
  }

  /// Get the PersistCookieJar (throws if not initialized).
  PersistCookieJar get cookieJar {
    if (_cookieJar == null) {
      throw StateError('DioHttpService not initialized. Call init() first.');
    }
    return _cookieJar!;
  }

  /// Initializes the Dio client and cookie manager.
  Future<void> init() async {
    if (_dio != null && _cookieJar != null) return;

    _dio = Dio(
      BaseOptions(
        baseUrl: Config.apiBaseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        contentType: 'application/json',
        headers: {'Accept': 'application/json'},
      ),
    );

    final secureStorage = SecureCookieStorage();
    _cookieJar = PersistCookieJar(storage: secureStorage);

    await _checkAndClearStaleCookies();

    _dio!.interceptors.add(CookieManager(_cookieJar!));

    _dio!.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        responseHeader: false,
      ),
    );
  }

  /// Clears stale cookies on iOS reinstall.
  Future<void> _checkAndClearStaleCookies() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final installId = prefs.getString(_installIdKey);

      if (Platform.isIOS && installId == null) {
        final cookies = await _cookieJar?.loadForRequest(
          Uri.parse(Config.apiBaseUrl),
        );
        if (cookies != null && cookies.isNotEmpty) {
          await _cookieJar?.deleteAll();
          logger.info('Cleared stale cookies on iOS reinstall');
        }
      }

      if (installId == null) {
        await prefs.setString(
          _installIdKey,
          DateTime.now().millisecondsSinceEpoch.toString(),
        );
      }
    } catch (e) {
      logger.severe('Error checking for stale cookies: $e');
    }
  }

  /// The configured Dio client.
  Dio get client => dio;

  /// Retrieves cookies for a given URL.
  Future<List<Cookie>> getCookies(String url) async {
    try {
      return await cookieJar.loadForRequest(Uri.parse(url));
    } catch (e) {
      logger.info('Error getting cookies: $e');
      return [];
    }
  }

  /// Clears all cookies from secure storage.
  Future<void> clearAllCookies() async {
    try {
      if (_cookieJar != null) {
        await _cookieJar!.deleteAll();
      }
    } catch (e) {
      logger.info('Error clearing cookies: $e');
    }
  }
}
