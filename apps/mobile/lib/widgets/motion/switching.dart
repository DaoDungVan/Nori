import 'package:flutter/material.dart';

Duration _length(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : const Duration(milliseconds: 280);

/// Opens room for its child and fades it in, and the reverse when hidden, so
/// that what is around glides instead of jumping.
class Reveal extends StatelessWidget {
  const Reveal({required this.visible, required this.child, super.key});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: _length(context),
    switchInCurve: Curves.easeInOutCubic,
    switchOutCurve: Curves.easeInOutCubic,
    layoutBuilder: (current, previous) => Stack(
      alignment: Alignment.topCenter,
      children: [...previous, ?current],
    ),
    transitionBuilder: (child, animation) => SizeTransition(
      sizeFactor: animation,
      alignment: Alignment.topCenter,
      child: FadeTransition(opacity: animation, child: child),
    ),
    child: visible ? child : const SizedBox(width: double.infinity),
  );
}

/// A line of text that cross-fades when its words change.
class FadingText extends StatelessWidget {
  const FadingText(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: _length(context),
    // The old words leave before the new ones arrive, so they never overlap.
    switchInCurve: const Interval(0.5, 1, curve: Curves.easeOut),
    switchOutCurve: const Interval(0.5, 1, curve: Curves.easeIn),
    child: Text(
      text,
      key: ValueKey(text),
      style: style,
      textAlign: TextAlign.center,
    ),
  );
}
