import 'package:flutter/material.dart';

/// A number that counts from its old value to its new one.
class CountingNumber extends StatelessWidget {
  const CountingNumber({
    required this.value,
    required this.format,
    this.style,
    super.key,
  });

  final int value;
  final String Function(int value) format;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, shown, _) => Text(format(shown.round()), style: style),
    );
  }
}
