// ignore_for_file: avoid-dynamic

import 'package:json_annotation/json_annotation.dart';

part 'base_http_response.g.dart';

/// Generic API response wrapper.
///
/// Expects JSON shape: `{ "code": 200, "msg": "OK", "data": ... }`
@JsonSerializable(genericArgumentFactories: true, constructor: '_')
class BaseResponse<T> {
  BaseResponse._({
    required this.statusCode,
    required this.message,
    required this.result,
  });

  factory BaseResponse.fromJson(
    Map<String, Object?> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$BaseResponseFromJson<T>(json, fromJsonT);

  @JsonKey(name: 'code')
  final int statusCode;

  @JsonKey(name: 'msg', defaultValue: '')
  final String message;

  @JsonKey(name: 'data')
  final T result;

  Map<String, dynamic> toJson(T? Function(T value) toJsonT) =>
      _$BaseResponseToJson<T>(this, toJsonT);
}
