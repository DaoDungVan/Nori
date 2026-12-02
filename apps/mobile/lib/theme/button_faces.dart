import 'package:flutter/material.dart';

/// The bundled font. Text styles set on a component replace the theme's, so
/// they have to name it again.
const appFont = 'BeVietnamPro';

/// A flat pill that shrinks a little while the finger is down.
ButtonStyle flatButtonStyle({
  required Color fill,
  required Color onFill,
  required Color idle,
  required Color onIdle,
}) {
  Color content(Set<WidgetState> states) =>
      states.contains(WidgetState.disabled) ? onIdle : onFill;

  return ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(Size.fromHeight(54)),
    padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 14)),
    shape: const WidgetStatePropertyAll(StadiumBorder()),
    side: const WidgetStatePropertyAll(BorderSide.none),
    elevation: const WidgetStatePropertyAll(0),
    backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    foregroundColor: WidgetStateProperty.resolveWith(content),
    iconColor: WidgetStateProperty.resolveWith(content),
    textStyle: const WidgetStatePropertyAll(
      TextStyle(fontFamily: appFont, fontSize: 15, fontWeight: FontWeight.w700),
    ),
    backgroundBuilder: (context, states, child) {
      final pressed = states.contains(WidgetState.pressed);
      final color = states.contains(WidgetState.disabled)
          ? idle
          : pressed
          ? Color.lerp(fill, onFill, 0.12)!
          : fill;
      final duration = MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 140);

      return AnimatedScale(
        scale: pressed ? 0.95 : 1,
        duration: duration,
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: duration,
          decoration: ShapeDecoration(
            shape: const StadiumBorder(),
            color: color,
          ),
          child: child,
        ),
      );
    },
  );
}
