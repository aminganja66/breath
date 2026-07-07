import 'package:equatable/equatable.dart';
import 'breath_phase.dart';
import 'breathing_animation_type.dart';

/// A complete, self-contained definition of one breathing technique:
/// its lineage, the phases of a single cycle, how many cycles make up
/// a round, and which animation illustrates it.
class BreathingMethod extends Equatable {
  const BreathingMethod({
    required this.id,
    required this.name,
    required this.tradition,
    required this.description,
    required this.phases,
    required this.cyclesPerRound,
    required this.defaultRounds,
    required this.animationType,
    this.roundClosingPhases = const [],
  });

  final String id;
  final String name;

  /// Short origin, e.g. "Navy SEAL stress-control technique".
  final String tradition;

  /// One-paragraph sourced blurb shown on the method detail page.
  final String description;

  /// The phases that make up a single breath cycle, repeated
  /// [cyclesPerRound] times per round.
  final List<BreathPhase> phases;

  /// Phases executed once at the end of every round, after [phases] has
  /// repeated [cyclesPerRound] times (used for retention holds, e.g. Wim Hof).
  final List<BreathPhase> roundClosingPhases;

  /// How many times [phases] repeats to complete one round.
  final int cyclesPerRound;

  /// Suggested number of rounds for a full session.
  final int defaultRounds;

  final BreathingAnimationType animationType;

  @override
  List<Object?> get props => [
    id,
    name,
    tradition,
    description,
    phases,
    roundClosingPhases,
    cyclesPerRound,
    defaultRounds,
    animationType,
  ];
}
