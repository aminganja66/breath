import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../domain/entities/breath_phase.dart';

/// Shows the phases of a single breath cycle as a horizontal row of chips,
/// e.g. "Inhale 4s -> Hold 4s -> Exhale 4s -> Hold 4s".
class PhaseTimeline extends StatelessWidget {
  const PhaseTimeline({super.key, required this.phases});

  final List<BreathPhase> phases;

  Color _colorFor(BreathPhaseKind kind) => switch (kind) {
    BreathPhaseKind.inhale => AppColors.inhale,
    BreathPhaseKind.holdFull || BreathPhaseKind.holdEmpty => AppColors.hold,
    BreathPhaseKind.exhale => AppColors.exhale,
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final phase in phases)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: _colorFor(phase.kind).withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '${phase.label} · ${phase.seconds}s',
              style: AppTypography.caption.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
      ],
    );
  }
}
