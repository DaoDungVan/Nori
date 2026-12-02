import 'package:flutter/material.dart';

/// A flat rounded surface that groups related content.
class SoftCard extends StatelessWidget {
  const SoftCard({required this.child, this.radius = 24, super.key});

  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    // A Material, so that ink of anything tappable inside shows.
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(radius),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
