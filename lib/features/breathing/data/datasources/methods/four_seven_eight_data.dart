import '../../models/breathing_method_model.dart';

/// 4-7-8 Breathing. Developed by Dr. Andrew Weil, who describes it as a
/// "natural tranquilizer for the nervous system" adapted from pranayama,
/// the breath-control practices of classical yoga.
final fourSevenEightData = BreathingMethodModel.fromJson({
  'id': 'four_seven_eight',
  'name': '4-7-8 Breathing',
  'tradition': 'Dr. Andrew Weil, adapted from pranayama',
  'description':
      'Popularized by integrative-medicine physician Dr. Andrew Weil, this '
      'technique inhales for 4 counts, holds for 7, and exhales slowly for '
      '8 — an asymmetric ratio that extends the exhale well beyond the '
      'inhale. Dr. Weil has described it as a "natural tranquilizer for '
      'the nervous system," and traces its roots to pranayama, the '
      'breath-control practices of classical yoga, adapted for a simple '
      'modern relaxation exercise.',
  'phases': [
    {'kind': 'inhale', 'label': 'Inhale', 'seconds': 4},
    {'kind': 'holdFull', 'label': 'Hold', 'seconds': 7},
    {'kind': 'exhale', 'label': 'Exhale', 'seconds': 8},
  ],
  'cyclesPerRound': 4,
  'defaultRounds': 3,
  'animationType': 'pulsingCircle',
});
