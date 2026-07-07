import 'dart:math';
import 'package:flutter/material.dart';
import '../../../domain/entities/breath_phase.dart';
import '../../bloc/session/session_step.dart';

/// Wim Hof Method: each quick power breath radiates an energy burst of
/// lines outward from a core, while retention and recovery holds show a
/// slow, steady glowing orb.
class WimHofAnimation extends StatefulWidget {
  const WimHofAnimation({
    super.key,
    required this.step,
    required this.background,
    required this.accent,
  });

  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  State<WimHofAnimation> createState() => _WimHofAnimationState();
}

class _WimHofAnimationState extends State<WimHofAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  bool get _isHold =>
      widget.step.phase.kind == BreathPhaseKind.holdEmpty ||
      widget.step.phase.kind == BreathPhaseKind.holdFull;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.step.phase.seconds),
    );
    _play(widget.step);
  }

  @override
  void didUpdateWidget(covariant WimHofAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.step != widget.step) _play(widget.step);
  }

  void _play(SessionStep step) {
    if (step.phase.kind == BreathPhaseKind.holdEmpty ||
        step.phase.kind == BreathPhaseKind.holdFull) {
      _controller.duration = const Duration(milliseconds: 1800);
      _controller.repeat(reverse: true);
    } else {
      _controller.duration = Duration(seconds: step.phase.seconds);
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return SizedBox(
          width: 240,
          height: 240,
          child: CustomPaint(
            painter: _BurstPainter(
              t: _controller.value,
              isHold: _isHold,
              recovering: widget.step.phase.kind == BreathPhaseKind.holdFull,
              background: widget.background,
              accent: widget.accent,
            ),
          ),
        );
      },
    );
  }
}

class _BurstPainter extends CustomPainter {
  _BurstPainter({
    required this.t,
    required this.isHold,
    required this.recovering,
    required this.background,
    required this.accent,
  });

  final double t;
  final bool isHold;
  final bool recovering;
  final Color background;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final coreRadius = isHold ? 46.0 + 10.0 * t : 40.0 + 12.0 * sin(t * pi);

    if (!isHold) {
      final linePaint = Paint()
        ..color = accent.withValues(alpha: (1 - t).clamp(0.0, 1.0))
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round;
      const lineCount = 12;
      for (var i = 0; i < lineCount; i++) {
        final angle = (2 * pi / lineCount) * i;
        final start = center + Offset(cos(angle), sin(angle)) * (coreRadius + 4);
        final end = center + Offset(cos(angle), sin(angle)) * (coreRadius + 4 + 70 * t);
        canvas.drawLine(start, end, linePaint);
      }
    }

    final glowAlpha = recovering ? 0.55 : 0.3 + 0.2 * t;
    canvas.drawCircle(
      center,
      coreRadius + 24,
      Paint()..color = accent.withValues(alpha: glowAlpha * 0.4),
    );
    canvas.drawCircle(
      center,
      coreRadius,
      Paint()..color = background.withValues(alpha: 0.9),
    );
    canvas.drawCircle(
      center,
      coreRadius,
      Paint()
        ..color = accent.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _BurstPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.isHold != isHold;
}
