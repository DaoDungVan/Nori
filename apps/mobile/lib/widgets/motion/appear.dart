import 'package:flutter/material.dart';

/// Fades and rises in. A larger `order` starts a little later.
class Appear extends StatelessWidget {
  const Appear({required this.child, this.order = 0, super.key});

  final int order;
  final Widget child;

  static const _step = 90;
  static const _length = 480;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final total = _length + _step * order;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(_step * order / total, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 28 * (1 - t)),
          child: child,
        ),
      ),
    );
  }
}
