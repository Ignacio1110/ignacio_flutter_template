import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/features/_example/bloc/example_bloc.dart';

void main() {
  group('ExampleBloc', () {
    late ExampleBloc bloc;

    setUp(() {
      bloc = ExampleBloc();
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state is correct', () {
      expect(bloc.state, const ExampleState());
      expect(bloc.state.status, ExampleStatus.initial);
      expect(bloc.state.items, isEmpty);
      expect(bloc.state.error, isNull);
    });

    blocTest<ExampleBloc, ExampleState>(
      'emits [loading, success] when ExampleDataLoaded is added',
      build: () => ExampleBloc(),
      act: (bloc) => bloc.add(const ExampleDataLoaded()),
      expect: () => [
        const ExampleState(status: ExampleStatus.loading),
        const ExampleState(status: ExampleStatus.success),
      ],
    );

    // TODO: Add tests with mocked repository, e.g.:
    //
    // blocTest<ExampleBloc, ExampleState>(
    //   'emits [loading, failure] when repository throws ApiException',
    //   setUp: () {
    //     when(() => mockRepository.getData())
    //         .thenThrow(const ServerErrorException('Server error', code: 500));
    //   },
    //   build: () => ExampleBloc(repository: mockRepository),
    //   act: (bloc) => bloc.add(const ExampleDataLoaded()),
    //   expect: () => [
    //     const ExampleState(status: ExampleStatus.loading),
    //     const ExampleState(
    //       status: ExampleStatus.failure,
    //       error: ExampleError.server,
    //     ),
    //   ],
    // );
  });
}
