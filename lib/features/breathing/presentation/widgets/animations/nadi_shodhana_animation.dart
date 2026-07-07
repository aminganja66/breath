import 'package:flutter/material.dart';
import '../../../domain/entities/breath_phase.dart';
import '../../bloc/session/session_step.dart';

enum _Side { left, right, both }

/// Nadi Shodhana: two soft panels, one per nostril, where the active side
/// brightens on its inhale/exhale and both glow evenly, dimly, during the
/// retention hold between sides.
class NadiShodhanaAnimation extends StatefulWidget {
  const NadiShodhanaAnimation({
    super.key,
    required this.step,
    required this.background,
    required this.accent,
  });

  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  State<NadiShodhanaAnimation> createState() => _NadiShodhanaAnimationState();
}

class _NadiShodhanaAnimationState extends State<NadiShodhanaAnimation>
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
  void didUpdateWidget(covariant NadiShodhanaAnimation oldWidget) {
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

  _Side get _side {
    final label = widget.step.phase.label;
    if (label.contains('Left')) return _Side.left;
    if (label.contains('Right')) return _Side.right;
    return _Side.both;
  }

  double _brightnessFor(double t) => switch (widget.step.phase.kind) {
    BreathPhaseKind.inhale => 0.35 + 0.65 * t,
    BreathPhaseKind.exhale => 1.0 - 0.65 * t,
    BreathPhaseKind.holdFull ||
    BreathPhaseKind.holdEmpty => 0.45 + 0.15 * (t < 0.5 ? t * 2 : 2 - t * 2),
  };

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final brightness = _brightnessFor(_controller.value);
        final side = _side;
        final leftAlpha = side == _Side.right ? 0.2 : brightness;
        final rightAlpha = side == _Side.left ? 0.2 : brightness;
        return SizedBox(
          width: 240,
          height: 180,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Panel(alpha: leftAlpha, background: widget.background, accent: widget.accent),
              const SizedBox(width: 16),
              _Panel(alpha: rightAlpha, background: widget.background, accent: widget.accent),
            ],
          ),
        );
      },
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.alpha,
    required this.background,
    required this.accent,
  });

  final double alpha;
  final Color background;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 160,
      decoration: BoxDecoration(
        color: background.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(48),
        border: Border.all(color: accent.withValues(alpha: alpha), width: 3),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: alpha * 0.5),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: alpha),
          ),
        ),
      ),
    );
  }
}
