import 'package:equatable/equatable.dart';
import '../../../domain/entities/breath_phase.dart';

/// One flattened, playable step of a session: a single [phase] occurring
/// within a specific [round] (and, unless [isRoundClosing], a specific
/// cycle within that round).
class SessionStep extends Equatable {
  const SessionStep({
    required this.phase,
    required this.round,
    required this.cycleInRound,
    required this.isRoundClosing,
  });

  final BreathPhase phase;
  final int round;
  final int cycleInRound;
  final bool isRoundClosing;

  @override
  List<Object?> get props => [phase, round, cycleInRound, isRoundClosing];
}
