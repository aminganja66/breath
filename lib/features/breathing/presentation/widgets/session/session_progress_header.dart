import 'package:flutter/material.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/utils/format_duration.dart';

/// Shows the current round and the running session timer above the
/// breathing animation.
class SessionProgressHeader extends StatelessWidget {
  const SessionProgressHeader({
    super.key,
    required this.currentRound,
    required this.totalRounds,
    required this.elapsedSeconds,
  });

  final int currentRound;
  final int totalRounds;
  final int elapsedSeconds;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Round $currentRound / $totalRounds', style: AppTypography.caption),
        Text(formatDuration(elapsedSeconds), style: AppTypography.caption),
      ],
    );
  }
}
