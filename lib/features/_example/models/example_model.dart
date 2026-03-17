import 'package:equatable/equatable.dart';

/// Domain model example.
///
/// - Uses [Equatable] for value equality.
/// - Includes a `fromDto()` factory to convert from remote DTO.
class ExampleModel extends Equatable {
  const ExampleModel({
    required this.id,
    required this.name,
  });

  /// Converts a remote DTO (or map) into a domain model.
  factory ExampleModel.fromDto(Map<String, dynamic> dto) {
    return ExampleModel(
      id: dto['id'] as String,
      name: dto['name'] as String,
    );
  }

  final String id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}
