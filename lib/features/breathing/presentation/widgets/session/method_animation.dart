import 'package:flutter/material.dart';
import '../../../domain/entities/breathing_animation_type.dart';
import '../../bloc/session/session_step.dart';
import '../animations/anapanasati_animation.dart';
import '../animations/box_breathing_animation.dart';
import '../animations/coherent_breathing_animation.dart';
import '../animations/four_seven_eight_animation.dart';
import '../animations/nadi_shodhana_animation.dart';
import '../animations/wim_hof_animation.dart';

/// Selects the one bespoke animation widget that matches [animationType].
/// Every [BreathingAnimationType] maps to exactly one widget below — none
/// are shared across methods.
class MethodAnimation extends StatelessWidget {
  const MethodAnimation({
    super.key,
    required this.animationType,
    required this.step,
    required this.background,
    required this.accent,
  });

  final BreathingAnimationType animationType;
  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return switch (animationType) {
      BreathingAnimationType.expandingSquare => BoxBreathingAnimation(
        step: step,
        background: background,
        accent: accent,
      ),
      BreathingAnimationType.pulsingCircle => FourSevenEightAnimation(
        step: step,
        background: background,
        accent: accent,
      ),
      BreathingAnimationType.energyBurst => WimHofAnimation(
        step: step,
        background: background,
        accent: accent,
      ),
      BreathingAnimationType.floatingLotus => AnapanasatiAnimation(
        step: step,
        background: background,
        accent: accent,
      ),
      BreathingAnimationType.alternatingGlow => NadiShodhanaAnimation(
        step: step,
        background: background,
        accent: accent,
      ),
      BreathingAnimationType.sineWaveOrb => CoherentBreathingAnimation(
        step: step,
        background: background,
        accent: accent,
      ),
    };
  }
}
