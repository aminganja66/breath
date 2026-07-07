import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

/// A single round pause/resume control for the active session.
class SessionControls extends StatelessWidget {
  const SessionControls({
    super.key,
    required this.isPaused,
    required this.onTogglePause,
  });

  final bool isPaused;
  final VoidCallback onTogglePause;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lavenderDeep,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTogglePause,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Icon(
            isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
            color: Colors.white,
            size: 32,
          ),
        ),
      ),
    );
  }
}
