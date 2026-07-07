import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_typography.dart';

/// A minimal stepper letting the user configure how many rounds a session
/// should run before starting it.
class RoundsSelector extends StatelessWidget {
  const RoundsSelector({
    super.key,
    required this.rounds,
    required this.onChanged,
    this.min = 1,
    this.max = 8,
  });

  final int rounds;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Rounds', style: AppTypography.title),
        const Spacer(),
        _StepButton(
          icon: Icons.remove_rounded,
          onPressed: rounds > min ? () => onChanged(rounds - 1) : null,
        ),
        SizedBox(
          width: 40,
          child: Text(
            '$rounds',
            textAlign: TextAlign.center,
            style: AppTypography.title,
          ),
        ),
        _StepButton(
          icon: Icons.add_rounded,
          onPressed: rounds < max ? () => onChanged(rounds + 1) : null,
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lavender,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 20, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
