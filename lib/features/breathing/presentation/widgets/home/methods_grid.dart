import 'package:flutter/material.dart';
import '../../../../../core/widgets/staggered_fade_in.dart';
import '../../../domain/entities/breathing_method.dart';
import 'method_card.dart';

/// Two-column pastel grid of every available breathing method, with a
/// staggered entrance animation.
class MethodsGrid extends StatelessWidget {
  const MethodsGrid({
    super.key,
    required this.methods,
    required this.onMethodTap,
  });

  final List<BreathingMethod> methods;
  final ValueChanged<BreathingMethod> onMethodTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      itemCount: methods.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.92,
      ),
      itemBuilder: (context, index) {
        final method = methods[index];
        return StaggeredFadeIn(
          index: index,
          child: MethodCard(
            method: method,
            onTap: () => onMethodTap(method),
          ),
        );
      },
    );
  }
}
