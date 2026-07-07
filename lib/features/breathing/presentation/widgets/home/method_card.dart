import 'package:flutter/material.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/theme/method_palette.dart';
import '../../../domain/entities/breathing_animation_type.dart';
import '../../../domain/entities/breathing_method.dart';

/// A single pastel, rounded card representing one breathing method on the
/// home grid.
class MethodCard extends StatelessWidget {
  const MethodCard({super.key, required this.method, required this.onTap});

  final BreathingMethod method;
  final VoidCallback onTap;

  IconData get _icon => switch (method.animationType) {
    BreathingAnimationType.expandingSquare => Icons.crop_square_rounded,
    BreathingAnimationType.pulsingCircle => Icons.circle_outlined,
    BreathingAnimationType.energyBurst => Icons.bolt_rounded,
    BreathingAnimationType.floatingLotus => Icons.spa_rounded,
    BreathingAnimationType.alternatingGlow => Icons.swap_horiz_rounded,
    BreathingAnimationType.sineWaveOrb => Icons.graphic_eq_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final background = methodBackground(method.id);
    final accent = methodAccent(method.id);

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.55),
                  shape: BoxShape.circle,
                ),
                child: Icon(_icon, color: accent, size: 22),
              ),
              const SizedBox(height: 14),
              Text(
                method.name,
                style: AppTypography.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                method.tradition,
                style: AppTypography.caption,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
