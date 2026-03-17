// ignore_for_file: strict_raw_type

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Attaches Firebase Auth token to every request.
class DioAuthInterceptor extends Interceptor {
  DioAuthInterceptor({required this.currentUser});

  final User? currentUser;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await currentUser?.getIdToken();
    options.headers['Authorization'] = 'Bearer $accessToken';
    return super.onRequest(options, handler);
  }
}
