import '../../models/breathing_method_model.dart';

/// Wim Hof Method. Developed by Dutch athlete Wim Hof, combining controlled
/// hyperventilation ("power breaths") with breath retention, drawing on
/// Tibetan Tummo breathing and modern cold-exposure research.
final wimHofData = BreathingMethodModel.fromJson({
  'id': 'wim_hof',
  'name': 'Wim Hof Method',
  'tradition': 'Wim Hof, drawing on Tibetan Tummo breathing',
  'description':
      'Developed by Dutch extreme-athlete Wim "The Iceman" Hof, this method '
      'cycles roughly 30 deep "power breaths" (full inhale, relaxed '
      'exhale, no pause) followed by a breath-retention hold after the '
      'final exhale, then a recovery breath held for about 15 seconds. Hof '
      'has cited Tibetan Tummo ("inner fire") breathing as an inspiration, '
      'and the method has since been studied by researchers at Radboud '
      'University for its effects on the autonomic nervous system and '
      'inflammatory response. Retention length is personal and should '
      'never be forced — stop the hold as soon as the urge to breathe is '
      'strong.',
  'phases': [
    {'kind': 'inhale', 'label': 'Power Inhale', 'seconds': 2},
    {'kind': 'exhale', 'label': 'Let Go', 'seconds': 1},
  ],
  'roundClosingPhases': [
    {'kind': 'holdEmpty', 'label': 'Retention', 'seconds': 45},
    {'kind': 'holdFull', 'label': 'Recovery Hold', 'seconds': 15},
  ],
  'cyclesPerRound': 30,
  'defaultRounds': 3,
  'animationType': 'energyBurst',
});
