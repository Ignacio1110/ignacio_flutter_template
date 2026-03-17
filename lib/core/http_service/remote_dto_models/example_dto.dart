import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_dto.freezed.dart';
part 'example_dto.g.dart';

/// Remote DTO example — uses Freezed + JsonKey for JSON serialization.
///
/// Run `make build_runner` after modifying this file.
@freezed
abstract class ExampleDto with _$ExampleDto {
  const factory ExampleDto({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _ExampleDto;

  factory ExampleDto.fromJson(Map<String, dynamic> json) =>
      _$ExampleDtoFromJson(json);
}
