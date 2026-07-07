import '../../models/breathing_method_model.dart';

/// Anapanasati (mindfulness of breathing). Described in the Anapanasati
/// Sutta of the Pali Canon as a core Buddhist meditation practice: simply
/// observing the natural breath rather than controlling its rhythm.
final anapanasatiData = BreathingMethodModel.fromJson({
  'id': 'anapanasati',
  'name': 'Anapanasati',
  'tradition': 'Buddhist meditation, Anapanasati Sutta',
  'description':
      'Anapanasati, literally "mindfulness of breathing," is one of the '
      'oldest recorded meditation practices, described in the Anapanasati '
      'Sutta of the Pali Canon attributed to the Buddha. Unlike paced '
      'techniques, it asks the practitioner to simply notice the breath as '
      'it naturally is — long or short, deep or shallow — without trying '
      'to change it, using that steady attention as an anchor for calm, '
      'present-moment awareness. This app paces the visual only as a soft '
      'suggestion; the traditional instruction is to let your own breath '
      'lead.',
  'phases': [
    {'kind': 'inhale', 'label': 'Notice the In-Breath', 'seconds': 5},
    {'kind': 'exhale', 'label': 'Notice the Out-Breath', 'seconds': 5},
  ],
  'cyclesPerRound': 6,
  'defaultRounds': 3,
  'animationType': 'floatingLotus',
});
