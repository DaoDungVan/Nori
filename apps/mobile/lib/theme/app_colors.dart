import 'package:flutter/painting.dart';

/// The only place in the app where raw colour values are allowed.
///
/// Sampled from the Nori leaf mascot (assets/images/nori-logo.png).
/// Widgets read colours through the theme.
abstract final class AppColors {
  /// Leaf body.
  static const Color mint = Color(0xFF76B9A2);

  /// Leaf vein and shading. Seed of the colour scheme.
  static const Color teal = Color(0xFF218C78);

  /// Arms and feet of the mascot.
  static const Color limb = Color(0xFF2D987F);

  /// Blush on the mascot cheeks.
  static const Color cheek = Color(0xFF4FA28A);

  /// Outline of the mascot.
  static const Color ink = Color(0xFF00282C);
}
