import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/app_typography.dart';
import '../bloc/methods/methods_bloc.dart';
import '../bloc/methods/methods_event.dart';
import '../bloc/methods/methods_state.dart';
import '../widgets/home/methods_grid.dart';

/// Landing screen: a pastel grid of every breathing method.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MethodsBloc>()..add(const MethodsRequested()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Breathe'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: Text(
                'Choose a technique and settle into a few calm minutes.',
                style: AppTypography.bodySoft,
              ),
            ),
            Expanded(
              child: BlocBuilder<MethodsBloc, MethodsState>(
                builder: (context, state) {
                  switch (state.status) {
                    case MethodsStatus.initial:
                    case MethodsStatus.loading:
                      return const Center(child: CircularProgressIndicator());
                    case MethodsStatus.failure:
                      return Center(
                        child: Text(
                          state.errorMessage ?? 'Something went wrong.',
                          style: AppTypography.bodySoft,
                        ),
                      );
                    case MethodsStatus.success:
                      return MethodsGrid(
                        methods: state.methods,
                        onMethodTap: (method) =>
                            context.push('/methods/${method.id}'),
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
