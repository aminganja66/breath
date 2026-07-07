import '../../models/breathing_method_model.dart';

/// Coherent Breathing (5-5). A resonance-frequency technique popularized
/// by Stephen Elliott, aiming for roughly six breaths per minute, the rate
/// at which heart-rate variability studies show cardiovascular and
/// respiratory rhythms fall into "coherence."
final coherentBreathingData = BreathingMethodModel.fromJson({
  'id': 'coherent_breathing',
  'name': 'Coherent Breathing',
  'tradition': 'Resonance-frequency breathing, Stephen Elliott',
  'description':
      'Coherent Breathing paces the breath at about six breaths per '
      'minute — five seconds in, five seconds out, with no holds — a rate '
      'popularized by biofeedback researcher Stephen Elliott as the '
      '"resonance frequency" at which heart rate variability, blood '
      'pressure rhythms, and respiration synchronize most efficiently. '
      'The steady, holdless pace makes it one of the gentlest techniques '
      'here, often used for everyday stress regulation rather than an '
      'acute calming exercise.',
  'phases': [
    {'kind': 'inhale', 'label': 'Inhale', 'seconds': 5},
    {'kind': 'exhale', 'label': 'Exhale', 'seconds': 5},
  ],
  'cyclesPerRound': 6,
  'defaultRounds': 3,
  'animationType': 'sineWaveOrb',
});
