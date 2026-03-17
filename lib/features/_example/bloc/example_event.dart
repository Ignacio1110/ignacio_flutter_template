part of 'example_bloc.dart';

/// Events for [ExampleBloc].
///
/// Use `sealed class` (Dart 3+) so the compiler enforces exhaustive handling.
sealed class ExampleEvent {
  const ExampleEvent();
}

/// Triggers initial data load.
final class ExampleDataLoaded extends ExampleEvent {
  const ExampleDataLoaded();
}

/// Triggers a data refresh.
final class ExampleRefreshRequested extends ExampleEvent {
  const ExampleRefreshRequested();
}
