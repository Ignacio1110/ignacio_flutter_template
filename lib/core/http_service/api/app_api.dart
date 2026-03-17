import 'package:dio/dio.dart';
import 'package:my_app/core/http_service/api/base_http_response.dart';
import 'package:retrofit/retrofit.dart';

part 'app_api.g.dart';

/// Central API definition using Retrofit.
///
/// Add your endpoints here. Run `make build_runner` after changes.
@RestApi()
abstract class AppApi {
  factory AppApi(
    Dio dio, {
    String? baseUrl,
  }) = _AppApi;

  // --- Example endpoints (replace with your own) ---

  /// Example: Login
  // @POST('/auth/login')
  // Future<BaseResponse<dynamic>> login(@Body() Map<String, dynamic> body);

  /// Example: Get items
  // @GET('/items')
  // Future<BaseResponse<List<dynamic>>> getItems();

  /// Example: Get item by ID
  // @GET('/items/{id}')
  // Future<BaseResponse<dynamic>> getItem(@Path('id') String id);
}
