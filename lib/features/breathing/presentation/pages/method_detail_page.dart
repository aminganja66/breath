import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/breathing_method.dart';
import '../bloc/methods/method_detail_bloc.dart';
import '../bloc/methods/method_detail_event.dart';
import '../bloc/methods/method_detail_state.dart';
import '../widgets/detail/phase_timeline.dart';
import '../widgets/detail/rounds_selector.dart';

/// Shows a method's origin, teaching blurb, and phase timing before the
/// user commits to a guided session.
class MethodDetailPage extends StatelessWidget {
  const MethodDetailPage({super.key, required this.methodId});

  final String methodId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MethodDetailBloc>()
        ..add(MethodDetailRequested(methodId)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocBuilder<MethodDetailBloc, MethodDetailState>(
          builder: (context, state) {
            switch (state.status) {
              case MethodDetailStatus.initial:
              case MethodDetailStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case MethodDetailStatus.failure:
                return Center(
                  child: Text(
                    state.errorMessage ?? 'Something went wrong.',
                    style: AppTypography.bodySoft,
                  ),
                );
              case MethodDetailStatus.success:
                return _MethodDetailContent(method: state.method!);
            }
          },
        ),
      ),
    );
  }
}

class _MethodDetailContent extends StatefulWidget {
  const _MethodDetailContent({required this.method});

  final BreathingMethod method;

  @override
  State<_MethodDetailContent> createState() => _MethodDetailContentState();
}

class _MethodDetailContentState extends State<_MethodDetailContent> {
  late int _rounds = widget.method.defaultRounds;

  @override
  Widget build(BuildContext context) {
    final method = widget.method;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(method.name, style: AppTypography.display),
            const SizedBox(height: 6),
            Text(method.tradition, style: AppTypography.caption),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(method.description, style: AppTypography.body),
                    const SizedBox(height: 24),
                    Text('One cycle', style: AppTypography.title),
                    const SizedBox(height: 12),
                    PhaseTimeline(phases: method.phases),
                    if (method.roundClosingPhases.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Each round ends with',
                        style: AppTypography.caption,
                      ),
                      const SizedBox(height: 8),
                      PhaseTimeline(phases: method.roundClosingPhases),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            RoundsSelector(
              rounds: _rounds,
              onChanged: (value) => setState(() => _rounds = value),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.push(
                  '/methods/${method.id}/session',
                  extra: (method: method, rounds: _rounds),
                ),
                child: const Text('Begin Session'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
