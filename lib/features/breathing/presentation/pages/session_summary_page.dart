import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/format_duration.dart';

/// A simple completion summary shown after a session finishes: how long it
/// ran and how many rounds were completed.
class SessionSummaryPage extends StatelessWidget {
  const SessionSummaryPage({
    super.key,
    required this.methodName,
    required this.elapsedSeconds,
    required this.rounds,
  });

  final String methodName;
  final int elapsedSeconds;
  final int rounds;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(
                  color: AppColors.mint,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.mintDeep,
                  size: 48,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Session complete',
                style: AppTypography.heading,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'You practiced $methodName',
                style: AppTypography.bodySoft,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SummaryStat(
                    label: 'Time',
                    value: formatDuration(elapsedSeconds),
                  ),
                  const SizedBox(width: 32),
                  _SummaryStat(label: 'Rounds', value: '$rounds'),
                ],
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTypography.display),
        const SizedBox(height: 4),
        Text(label, style: AppTypography.caption),
      ],
    );
  }
}
