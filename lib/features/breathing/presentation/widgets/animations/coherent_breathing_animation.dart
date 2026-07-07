import 'dart:math';
import 'package:flutter/material.dart';
import '../../../domain/entities/breath_phase.dart';
import '../../bloc/session/session_step.dart';

/// Coherent Breathing: a single continuous sine wave — inhale is the rising
/// half, exhale the falling half — with an orb riding the crest and trough
/// at the smooth ~6-breaths-per-minute resonance pace.
class CoherentBreathingAnimation extends StatefulWidget {
  const CoherentBreathingAnimation({
    super.key,
    required this.step,
    required this.background,
    required this.accent,
  });

  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  State<CoherentBreathingAnimation> createState() =>
      _CoherentBreathingAnimationState();
}

class _CoherentBreathingAnimationState
    extends State<CoherentBreathingAnimation>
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
  void didUpdateWidget(covariant CoherentBreathingAnimation oldWidget) {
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

  double _angleFor(double t) => widget.step.phase.kind == BreathPhaseKind.inhale
      ? -pi / 2 + pi * t
      : pi / 2 + pi * t;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return SizedBox(
          width: 260,
          height: 200,
          child: CustomPaint(
            painter: _SineWavePainter(
              angle: _angleFor(_controller.value),
              background: widget.background,
              accent: widget.accent,
            ),
          ),
        );
      },
    );
  }
}

class _SineWavePainter extends CustomPainter {
  _SineWavePainter({
    required this.angle,
    required this.background,
    required this.accent,
  });

  final double angle;
  final Color background;
  final Color accent;

  static const double _amplitude = 46;
  static const double _frequency = 1.4;

  double _waveY(double centerY, double localAngle) =>
      centerY + _amplitude * sin(localAngle);

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;

    canvas.drawCircle(
      size.center(Offset.zero),
      86,
      Paint()..color = background.withValues(alpha: 0.5),
    );

    final wavePath = Path();
    for (var x = 0.0; x <= size.width; x += 2) {
      final localAngle = angle + (x - size.width / 2) / size.width * 2 * pi * _frequency;
      final y = _waveY(centerY, localAngle);
      if (x == 0) {
        wavePath.moveTo(x, y);
      } else {
        wavePath.lineTo(x, y);
      }
    }
    canvas.drawPath(
      wavePath,
      Paint()
        ..color = accent.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    final orbCenter = Offset(size.width / 2, _waveY(centerY, angle));
    canvas.drawCircle(
      orbCenter,
      16,
      Paint()..color = accent.withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
    canvas.drawCircle(orbCenter, 12, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(covariant _SineWavePainter oldDelegate) =>
      oldDelegate.angle != angle;
}
