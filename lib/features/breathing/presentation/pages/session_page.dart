import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/method_palette.dart';
import '../../domain/entities/breathing_method.dart';
import '../bloc/session/breathing_session_bloc.dart';
import '../bloc/session/breathing_session_event.dart';
import '../bloc/session/breathing_session_state.dart';
import '../widgets/session/method_animation.dart';
import '../widgets/session/session_controls.dart';
import '../widgets/session/session_progress_header.dart';

/// Runs a guided session for [method], showing its bespoke animation, the
/// current phase label, a session timer, and pause/resume controls.
class SessionPage extends StatelessWidget {
  const SessionPage({super.key, required this.method, required this.rounds});

  final BreathingMethod method;
  final int rounds;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<BreathingSessionBloc>()
        ..add(SessionStarted(method: method, rounds: rounds)),
      child: BlocConsumer<BreathingSessionBloc, BreathingSessionState>(
        listener: (context, state) {
          if (state.status == BreathingSessionStatus.completed) {
            context.pushReplacement(
              '/summary',
              extra: (
                methodName: method.name,
                elapsedSeconds: state.elapsedSeconds,
                rounds: rounds,
              ),
            );
          }
        },
        builder: (context, state) {
          final step = state.currentStep;
          final background = methodBackground(method.id);
          final accent = methodAccent(method.id);

          return Scaffold(
            appBar: AppBar(title: Text(method.name)),
            body: step == null
                ? const Center(child: CircularProgressIndicator())
                : SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: Column(
                        children: [
                          SessionProgressHeader(
                            currentRound: step.round,
                            totalRounds: rounds,
                            elapsedSeconds: state.elapsedSeconds,
                          ),
                          Expanded(
                            child: Center(
                              child: MethodAnimation(
                                animationType: method.animationType,
                                step: step,
                                background: background,
                                accent: accent,
                              ),
                            ),
                          ),
                          Text(step.phase.label, style: AppTypography.phaseLabel),
                          const SizedBox(height: 8),
                          Text(
                            '${state.secondsRemainingInStep}s',
                            style: AppTypography.timer,
                          ),
                          const SizedBox(height: 24),
                          SessionControls(
                            isPaused:
                                state.status == BreathingSessionStatus.paused,
                            onTogglePause: () {
                              final bloc = context.read<BreathingSessionBloc>();
                              if (state.status ==
                                  BreathingSessionStatus.paused) {
                                bloc.add(const SessionResumed());
                              } else {
                                bloc.add(const SessionPaused());
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
