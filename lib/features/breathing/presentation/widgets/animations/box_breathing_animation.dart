import 'package:flutter/material.dart';
import '../../../domain/entities/breath_phase.dart';
import '../../bloc/session/session_step.dart';

/// Box Breathing: a square that expands on the inhale, holds at full size,
/// contracts on the exhale, and holds empty — while a dot traces the
/// square's perimeter, one side per phase.
class BoxBreathingAnimation extends StatefulWidget {
  const BoxBreathingAnimation({
    super.key,
    required this.step,
    required this.background,
    required this.accent,
  });

  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  State<BoxBreathingAnimation> createState() => _BoxBreathingAnimationState();
}

class _BoxBreathingAnimationState extends State<BoxBreathingAnimation>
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
  void didUpdateWidget(covariant BoxBreathingAnimation oldWidget) {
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

  double _scaleFor(double t) {
    final kind = widget.step.phase.kind;
    return switch (kind) {
      BreathPhaseKind.inhale => 0.72 + 0.28 * t,
      BreathPhaseKind.holdFull => 1.0,
      BreathPhaseKind.exhale => 1.0 - 0.28 * t,
      BreathPhaseKind.holdEmpty => 0.72,
    };
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        return SizedBox(
          width: 220,
          height: 220,
          child: CustomPaint(
            painter: _BoxPainter(
              scale: _scaleFor(t),
              progress: t,
              kind: widget.step.phase.kind,
              background: widget.background,
              accent: widget.accent,
            ),
          ),
        );
      },
    );
  }
}

class _BoxPainter extends CustomPainter {
  _BoxPainter({
    required this.scale,
    required this.progress,
    required this.kind,
    required this.background,
    required this.accent,
  });

  final double scale;
  final double progress;
  final BreathPhaseKind kind;
  final Color background;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const maxSide = 200.0;
    final side = maxSide * scale;
    final rect = Rect.fromCenter(center: center, width: side, height: side);

    final fill = Paint()..color = background.withValues(alpha: 0.6);
    final border = Paint()
      ..color = accent.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(28));
    canvas.drawRRect(rrect, fill);
    canvas.drawRRect(rrect, border);

    final dot = switch (kind) {
      BreathPhaseKind.inhale => Offset.lerp(rect.topLeft, rect.topRight, progress)!,
      BreathPhaseKind.holdFull => Offset.lerp(rect.topRight, rect.bottomRight, progress)!,
      BreathPhaseKind.exhale => Offset.lerp(rect.bottomRight, rect.bottomLeft, progress)!,
      BreathPhaseKind.holdEmpty => Offset.lerp(rect.bottomLeft, rect.topLeft, progress)!,
    };
    canvas.drawCircle(dot, 8, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(covariant _BoxPainter oldDelegate) =>
      oldDelegate.scale != scale || oldDelegate.progress != progress;
}
