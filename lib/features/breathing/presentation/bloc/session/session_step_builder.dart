import '../../../domain/entities/breathing_method.dart';
import 'session_step.dart';

/// Flattens a [method] into the ordered list of [SessionStep]s a session
/// will play through, repeating [method.phases] [method.cyclesPerRound]
/// times per round, followed once by [method.roundClosingPhases], for
/// [rounds] rounds.
List<SessionStep> buildSessionSteps(BreathingMethod method, int rounds) {
  final steps = <SessionStep>[];
  for (var round = 1; round <= rounds; round++) {
    for (var cycle = 1; cycle <= method.cyclesPerRound; cycle++) {
      for (final phase in method.phases) {
        steps.add(
          SessionStep(
            phase: phase,
            round: round,
            cycleInRound: cycle,
            isRoundClosing: false,
          ),
        );
      }
    }
    for (final phase in method.roundClosingPhases) {
      steps.add(
        SessionStep(
          phase: phase,
          round: round,
          cycleInRound: method.cyclesPerRound,
          isRoundClosing: true,
        ),
      );
    }
  }
  return steps;
}
