import '../../models/breathing_method_model.dart';

/// Nadi Shodhana (alternate-nostril breathing). A classical hatha yoga
/// pranayama technique intended to balance the body's two primary energy
/// channels (nadis), traditionally practiced by closing one nostril at a
/// time with the fingers of the right hand.
final nadiShodhanaData = BreathingMethodModel.fromJson({
  'id': 'nadi_shodhana',
  'name': 'Nadi Shodhana',
  'tradition': 'Classical hatha yoga pranayama',
  'description':
      'Nadi Shodhana, or "channel-clearing breath," is a foundational '
      'pranayama practice from the hatha yoga tradition, described in '
      'texts such as the Hatha Yoga Pradipika. The practitioner alternates '
      'breathing through the left and right nostril, traditionally using '
      'the thumb and ring finger to close each side in turn, with the aim '
      'of balancing the body\'s two primary energy channels and settling '
      'the mind before meditation. This guided version keeps the four-part '
      'left/right rhythm with a brief hold between switches.',
  'phases': [
    {'kind': 'inhale', 'label': 'Inhale · Left', 'seconds': 4},
    {'kind': 'holdFull', 'label': 'Hold', 'seconds': 2},
    {'kind': 'exhale', 'label': 'Exhale · Right', 'seconds': 4},
    {'kind': 'inhale', 'label': 'Inhale · Right', 'seconds': 4},
    {'kind': 'holdFull', 'label': 'Hold', 'seconds': 2},
    {'kind': 'exhale', 'label': 'Exhale · Left', 'seconds': 4},
  ],
  'cyclesPerRound': 4,
  'defaultRounds': 3,
  'animationType': 'alternatingGlow',
});
