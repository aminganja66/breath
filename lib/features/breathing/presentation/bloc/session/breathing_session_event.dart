import 'package:equatable/equatable.dart';
import '../../../domain/entities/breathing_method.dart';

abstract class BreathingSessionEvent extends Equatable {
  const BreathingSessionEvent();

  @override
  List<Object?> get props => [];
}

/// Begins a new session for [method], repeated for [rounds] rounds.
class SessionStarted extends BreathingSessionEvent {
  const SessionStarted({required this.method, required this.rounds});

  final BreathingMethod method;
  final int rounds;

  @override
  List<Object?> get props => [method, rounds];
}

class SessionPaused extends BreathingSessionEvent {
  const SessionPaused();
}

class SessionResumed extends BreathingSessionEvent {
  const SessionResumed();
}

/// Fired once per second by the bloc's internal timer while running.
class SessionTicked extends BreathingSessionEvent {
  const SessionTicked();
}
