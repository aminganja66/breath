import 'package:flutter/material.dart';

/// Generic entrance animation: fades and slides its [child] up into place.
/// Used for list/grid entrance choreography across the app — this is a
/// shared UI transition, not one of the method-specific breathing
/// animations, so reusing it is intentional.
class StaggeredFadeIn extends StatelessWidget {
  const StaggeredFadeIn({
    super.key,
    required this.child,
    required this.index,
    this.baseDelay = const Duration(milliseconds: 60),
  });

  final Widget child;
  final int index;
  final Duration baseDelay;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(index),
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + index * baseDelay.inMilliseconds),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 24),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
