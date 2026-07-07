import 'dart:math';
import 'package:flutter/material.dart';
import '../../../domain/entities/breath_phase.dart';
import '../../bloc/session/session_step.dart';

/// Anapanasati: a lotus that drifts gently upward and opens as attention
/// rests on the in-breath, then settles and softly closes on the
/// out-breath — a slow, natural float rather than a forced rhythm.
class AnapanasatiAnimation extends StatefulWidget {
  const AnapanasatiAnimation({
    super.key,
    required this.step,
    required this.background,
    required this.accent,
  });

  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  State<AnapanasatiAnimation> createState() => _AnapanasatiAnimationState();
}

class _AnapanasatiAnimationState extends State<AnapanasatiAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.step.phase.seconds),
    )..forward();
  }

  @override
  void didUpdateWidget(covariant AnapanasatiAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.step != widget.step) {
      _controller.duration = Duration(seconds: widget.step.phase.seconds);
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
    final rising = widget.step.phase.kind == BreathPhaseKind.inhale;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final e = Curves.easeInOut.transform(_controller.value);
        final progress = rising ? e : 1 - e;
        final lift = 18 * progress;
        final spread = 0.75 + 0.25 * progress;
        return SizedBox(
          width: 220,
          height: 220,
          child: Transform.translate(
            offset: Offset(0, -lift),
            child: CustomPaint(
              painter: _LotusPainter(
                spread: spread,
                background: widget.background,
                accent: widget.accent,
              ),
              size: const Size(200, 200),
            ),
          ),
        );
      },
    );
  }
}

class _LotusPainter extends CustomPainter {
  _LotusPainter({
    required this.spread,
    required this.background,
    required this.accent,
  });

  final double spread;
  final Color background;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    canvas.drawCircle(
      center,
      90,
      Paint()..color = background.withValues(alpha: 0.55),
    );

    const petalCount = 8;
    final petalPaint = Paint()..color = accent.withValues(alpha: 0.85);
    for (var i = 0; i < petalCount; i++) {
      final angle = (2 * pi / petalCount) * i;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final petal = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(16 * spread, -34 * spread, 0, -70 * spread)
        ..quadraticBezierTo(-16 * spread, -34 * spread, 0, 0);
      canvas.drawPath(petal, petalPaint);
      canvas.restore();
    }

    canvas.drawCircle(center, 16, Paint()..color = accent.withValues(alpha: 0.95));
  }

  @override
  bool shouldRepaint(covariant _LotusPainter oldDelegate) =>
      oldDelegate.spread != spread;
}
