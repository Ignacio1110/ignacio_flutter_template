import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/_example/bloc/example_bloc.dart';

/// Example page — each page defines a `static const path` for GoRouter.
class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});

  static const path = '/example';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExampleBloc()..add(const ExampleDataLoaded()),
      child: const _ExampleView(),
    );
  }
}

class _ExampleView extends StatelessWidget {
  const _ExampleView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Example'),
      ),
      body: BlocBuilder<ExampleBloc, ExampleState>(
        builder: (context, state) {
          return switch (state.status) {
            ExampleStatus.initial ||
            ExampleStatus.loading =>
              const Center(child: CircularProgressIndicator()),
            ExampleStatus.failure => Center(
                child: Text(
                  // TODO: Replace with i18n: context.t.example_page.error.{type}
                  switch (state.error) {
                    ExampleError.network => 'Network error',
                    ExampleError.server => 'Server error',
                    ExampleError.unknown || null => 'Unknown error',
                  },
                ),
              ),
            ExampleStatus.success => ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(state.items[index]));
                },
              ),
          };
        },
      ),
    );
  }
}
