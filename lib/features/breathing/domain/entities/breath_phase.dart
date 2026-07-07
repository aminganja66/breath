import 'package:equatable/equatable.dart';

/// The kind of instruction a [BreathPhase] represents.
enum BreathPhaseKind { inhale, holdFull, exhale, holdEmpty }

/// One step of a breathing cycle, e.g. "Inhale for 4 seconds".
class BreathPhase extends Equatable {
  const BreathPhase({
    required this.kind,
    required this.label,
    required this.seconds,
  });

  final BreathPhaseKind kind;
  final String label;
  final int seconds;

  @override
  List<Object?> get props => [kind, label, seconds];
}
