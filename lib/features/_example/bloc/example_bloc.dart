import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/exceptions/api_exceptions.dart';
import 'package:my_app/core/utils/logger.dart';

part 'example_event.dart';
part 'example_state.dart';

/// Example BLoC — copy this as a starting point for new features.
class ExampleBloc extends Bloc<ExampleEvent, ExampleState> {
  ExampleBloc()
      : super(const ExampleState()) {
    on<ExampleDataLoaded>(_onDataLoaded);
    on<ExampleRefreshRequested>(_onRefreshRequested);
  }

  Future<void> _onDataLoaded(
    ExampleDataLoaded event,
    Emitter<ExampleState> emit,
  ) async {
    emit(state.copyWith(status: ExampleStatus.loading));

    try {
      // TODO: Call repository to fetch data
      // final data = await _repository.getData();

      emit(
        state.copyWith(
          status: ExampleStatus.success,
          // items: data,
        ),
      );
    } on ApiException catch (e) {
      logger.severe('ExampleBloc._onDataLoaded: $e');
      emit(
        state.copyWith(
          status: ExampleStatus.failure,
          error: e is TimeoutException || e is NoInternetException
              ? ExampleError.network
              : ExampleError.server,
        ),
      );
    } catch (e) {
      logger.severe('ExampleBloc._onDataLoaded unexpected: $e');
      emit(
        state.copyWith(
          status: ExampleStatus.failure,
          error: ExampleError.unknown,
        ),
      );
    }
  }

  Future<void> _onRefreshRequested(
    ExampleRefreshRequested event,
    Emitter<ExampleState> emit,
  ) async {
    add(const ExampleDataLoaded());
  }
}
