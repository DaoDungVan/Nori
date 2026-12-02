import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(
    _scheme(Brightness.light).copyWith(
      primaryContainer: AppColors.mint,
      onPrimaryContainer: AppColors.ink,
      onSurface: AppColors.ink,
    ),
  );

  static ThemeData dark() =>
      _build(_scheme(Brightness.dark).copyWith(surface: AppColors.ink));

  static ColorScheme _scheme(Brightness brightness) =>
      ColorScheme.fromSeed(seedColor: AppColors.teal, brightness: brightness);

  static ThemeData _build(ColorScheme scheme) => ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
    ),
  );
}
