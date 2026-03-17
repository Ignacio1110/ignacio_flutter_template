part of 'example_bloc.dart';

/// Status enum for tracking async operations.
enum ExampleStatus { initial, loading, success, failure }

/// Error type enum — UI layer maps this to i18n strings via `context.t`.
///
/// This keeps BLoC free of display strings and supports multi-language.
enum ExampleError {
  /// Network-related errors (timeout, no internet).
  network,

  /// Server returned an error response.
  server,

  /// An unexpected/unknown error.
  unknown,
}

/// State for [ExampleBloc].
///
/// Uses [Equatable] + manual `copyWith()`. Do NOT use Freezed for state.
class ExampleState extends Equatable {
  const ExampleState({
    this.status = ExampleStatus.initial,
    this.items = const [],
    this.error,
  });

  final ExampleStatus status;
  final List<String> items;
  final ExampleError? error;

  ExampleState copyWith({
    ExampleStatus? status,
    List<String>? items,
    ExampleError? error,
  }) {
    return ExampleState(
      status: status ?? this.status,
      items: items ?? this.items,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, items, error];
}
