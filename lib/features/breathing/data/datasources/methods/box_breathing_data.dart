import '../../models/breathing_method_model.dart';

/// Box Breathing (4-4-4-4). Popularized among Navy SEALs and other tactical
/// units as a rapid stress-control technique, and widely taught by former
/// SEAL commander Mark Divine as part of "SEALFIT" training.
final boxBreathingData = BreathingMethodModel.fromJson({
  'id': 'box_breathing',
  'name': 'Box Breathing',
  'tradition': 'Navy SEAL stress-control technique',
  'description':
      'Also called "four-square breathing," this method traces the four '
      'equal sides of a box: inhale, hold, exhale, hold, each for a count '
      'of four. It was popularized by former U.S. Navy SEAL commander Mark '
      'Divine as a way to stay calm and focused under pressure, and is now '
      'taught widely in military, law-enforcement, and first-responder '
      'training as a fast, portable tool for down-regulating the stress '
      'response before high-stakes tasks.',
  'phases': [
    {'kind': 'inhale', 'label': 'Inhale', 'seconds': 4},
    {'kind': 'holdFull', 'label': 'Hold', 'seconds': 4},
    {'kind': 'exhale', 'label': 'Exhale', 'seconds': 4},
    {'kind': 'holdEmpty', 'label': 'Hold', 'seconds': 4},
  ],
  'cyclesPerRound': 4,
  'defaultRounds': 3,
  'animationType': 'expandingSquare',
});
