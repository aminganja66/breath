import 'package:equatable/equatable.dart';
import '../../../domain/entities/breathing_method.dart';
import 'session_step.dart';

enum BreathingSessionStatus { initial, running, paused, completed }

class BreathingSessionState extends Equatable {
  const BreathingSessionState({
    this.status = BreathingSessionStatus.initial,
    this.method,
    this.steps = const [],
    this.stepIndex = 0,
    this.secondsRemainingInStep = 0,
    this.elapsedSeconds = 0,
    this.totalRounds = 0,
  });

  final BreathingSessionStatus status;
  final BreathingMethod? method;
  final List<SessionStep> steps;
  final int stepIndex;
  final int secondsRemainingInStep;
  final int elapsedSeconds;
  final int totalRounds;

  SessionStep? get currentStep =>
      stepIndex < steps.length ? steps[stepIndex] : null;

  int get totalDurationSeconds =>
      steps.fold(0, (sum, step) => sum + step.phase.seconds);

  double get sessionProgress =>
      totalDurationSeconds == 0 ? 0 : elapsedSeconds / totalDurationSeconds;

  BreathingSessionState copyWith({
    BreathingSessionStatus? status,
    BreathingMethod? method,
    List<SessionStep>? steps,
    int? stepIndex,
    int? secondsRemainingInStep,
    int? elapsedSeconds,
    int? totalRounds,
  }) {
    return BreathingSessionState(
      status: status ?? this.status,
      method: method ?? this.method,
      steps: steps ?? this.steps,
      stepIndex: stepIndex ?? this.stepIndex,
      secondsRemainingInStep:
          secondsRemainingInStep ?? this.secondsRemainingInStep,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      totalRounds: totalRounds ?? this.totalRounds,
    );
  }

  @override
  List<Object?> get props => [
    status,
    method,
    steps,
    stepIndex,
    secondsRemainingInStep,
    elapsedSeconds,
    totalRounds,
  ];
}
