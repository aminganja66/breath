import 'package:flutter/material.dart';
import '../../../domain/entities/breath_phase.dart';
import '../../bloc/session/session_step.dart';

/// 4-7-8 Breathing: a soft circle that swells on the inhale, holds with a
/// slow shimmering pulse, and empties on the long exhale.
class FourSevenEightAnimation extends StatefulWidget {
  const FourSevenEightAnimation({
    super.key,
    required this.step,
    required this.background,
    required this.accent,
  });

  final SessionStep step;
  final Color background;
  final Color accent;

  @override
  State<FourSevenEightAnimation> createState() =>
      _FourSevenEightAnimationState();
}

class _FourSevenEightAnimationState extends State<FourSevenEightAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _durationFor(widget.step));
    _play(widget.step);
  }

  @override
  void didUpdateWidget(covariant FourSevenEightAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.step != widget.step) _play(widget.step);
  }

  Duration _durationFor(SessionStep step) =>
      step.phase.kind == BreathPhaseKind.holdFull
      ? const Duration(milliseconds: 1400)
      : Duration(seconds: step.phase.seconds);

  void _play(SessionStep step) {
    _controller.duration = _durationFor(step);
    if (step.phase.kind == BreathPhaseKind.holdFull) {
      _controller.repeat(reverse: true);
    } else {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _scaleFor(double t) => switch (widget.step.phase.kind) {
    BreathPhaseKind.inhale => 0.55 + 0.45 * Curves.easeInOut.transform(t),
    BreathPhaseKind.holdFull => 0.96 + 0.04 * t,
    BreathPhaseKind.exhale => 1.0 - 0.45 * Curves.easeInOut.transform(t),
    BreathPhaseKind.holdEmpty => 0.55,
  };

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final scale = _scaleFor(_controller.value);
        return SizedBox(
          width: 220,
          height: 220,
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.scale(
                  scale: scale + 0.18,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.background.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.accent.withValues(alpha: 0.85),
                      boxShadow: [
                        BoxShadow(
                          color: widget.accent.withValues(alpha: 0.4),
                          blurRadius: 24,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
