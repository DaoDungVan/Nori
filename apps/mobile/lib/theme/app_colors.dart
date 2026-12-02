import 'package:flutter/painting.dart';

/// The only place in the app where raw colour values are allowed.
///
/// The brand colours are sampled from the Nori leaf mascot
/// (assets/images/nori-logo.png).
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

  // Day: warm paper behind the energy leaf.
  static const Color paper = Color(0xFFF6F8F4);
  static const Color paleLeaf = Color(0xFFDCEBE3);
  static const Color field = Color(0xFFEBF1EC);
  static const Color muted = Color(0xFF52706B);

  // Light surfaces and the water by night.
  static const Color shine = Color(0xFFFFFFFF);
  static const Color waterBright = Color(0xFF4CC2A2);

  // Night: the dark theme.
  static const Color night = Color(0xFF07191C);
  static const Color nightSurface = Color(0xFF12292E);
  static const Color nightIdle = Color(0xFF24474D);
  static const Color nightText = Color(0xFFEAF6F1);
  static const Color nightMuted = Color(0xFF8FB3A9);
  static const Color lime = Color(0xFFC6F36B);

  /// Filled buttons by day: dark enough for white text.
  static const Color tealDeep = Color(0xFF17705F);

  // The energy eaten leaf.
  static const Color amber = Color(0xFFD69445);
  static const Color amberWave = Color(0xFFE9BC85);
  static const Color amberPale = Color(0xFFF7ECDA);
  static const Color amberDeep = Color(0xFF8A5A1E);
  static const Color amberNight = Color(0xFFF2A94A);
  static const Color amberDark = Color(0xFF3A2E1E);

  // The trained muscles leaf.
  static const Color blue = Color(0xFF5F76D2);
  static const Color blueWave = Color(0xFF9FAEE6);
  static const Color bluePale = Color(0xFFE4E9F9);
  static const Color blueDeep = Color(0xFF3C4CA3);
  static const Color blueNight = Color(0xFF7EA2F5);
  static const Color blueDark = Color(0xFF1F2B45);
}
