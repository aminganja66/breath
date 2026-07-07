import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'breathing_session_event.dart';
import 'breathing_session_state.dart';
import 'session_step_builder.dart';

/// Drives a single guided breathing session: phase-by-phase timing, round
/// counting, pause/resume, and a haptic tick on every phase change. Emits
/// [BreathingSessionState] which every method-specific animation widget
/// listens to for its current phase and progress.
class BreathingSessionBloc
    extends Bloc<BreathingSessionEvent, BreathingSessionState> {
  BreathingSessionBloc() : super(const BreathingSessionState()) {
    on<SessionStarted>(_onStarted);
    on<SessionPaused>(_onPaused);
    on<SessionResumed>(_onResumed);
    on<SessionTicked>(_onTicked);
  }

  Timer? _timer;

  void _onStarted(SessionStarted event, Emitter<BreathingSessionState> emit) {
    final steps = buildSessionSteps(event.method, event.rounds);
    emit(
      BreathingSessionState(
        status: BreathingSessionStatus.running,
        method: event.method,
        steps: steps,
        stepIndex: 0,
        secondsRemainingInStep: steps.isNotEmpty ? steps.first.phase.seconds : 0,
        elapsedSeconds: 0,
        totalRounds: event.rounds,
      ),
    );
    unawaited(HapticFeedback.mediumImpact());
    _startTimer();
  }

  void _onPaused(SessionPaused event, Emitter<BreathingSessionState> emit) {
    if (state.status != BreathingSessionStatus.running) return;
    _timer?.cancel();
    emit(state.copyWith(status: BreathingSessionStatus.paused));
  }

  void _onResumed(SessionResumed event, Emitter<BreathingSessionState> emit) {
    if (state.status != BreathingSessionStatus.paused) return;
    emit(state.copyWith(status: BreathingSessionStatus.running));
    _startTimer();
  }

  void _onTicked(SessionTicked event, Emitter<BreathingSessionState> emit) {
    if (state.status != BreathingSessionStatus.running) return;

    final remaining = state.secondsRemainingInStep - 1;
    final elapsed = state.elapsedSeconds + 1;

    if (remaining > 0) {
      emit(
        state.copyWith(
          secondsRemainingInStep: remaining,
          elapsedSeconds: elapsed,
        ),
      );
      return;
    }

    final nextIndex = state.stepIndex + 1;
    if (nextIndex >= state.steps.length) {
      _timer?.cancel();
      emit(
        state.copyWith(
          status: BreathingSessionStatus.completed,
          elapsedSeconds: elapsed,
          secondsRemainingInStep: 0,
        ),
      );
      return;
    }

    unawaited(HapticFeedback.mediumImpact());
    emit(
      state.copyWith(
        stepIndex: nextIndex,
        secondsRemainingInStep: state.steps[nextIndex].phase.seconds,
        elapsedSeconds: elapsed,
      ),
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed) add(const SessionTicked());
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
