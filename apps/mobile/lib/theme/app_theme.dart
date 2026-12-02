import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'button_faces.dart';
import 'leaf_colors.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(
    _scheme(Brightness.light).copyWith(
      primary: AppColors.teal,
      onPrimary: AppColors.paper,
      primaryContainer: AppColors.tealDeep,
      onPrimaryContainer: AppColors.shine,
      surfaceContainerLowest: AppColors.shine,
      secondaryContainer: AppColors.paleLeaf,
      onSecondaryContainer: AppColors.ink,
      surface: AppColors.paper,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.muted,
      surfaceContainerHigh: AppColors.field,
      surfaceContainerHighest: AppColors.paleLeaf,
    ),
    leaf: LeafColors.light,
  );

  static ThemeData dark() => _build(
    _scheme(Brightness.dark).copyWith(
      primary: AppColors.lime,
      onPrimary: AppColors.night,
      primaryContainer: AppColors.lime,
      onPrimaryContainer: AppColors.night,
      surfaceContainerLowest: AppColors.nightSurface,
      secondaryContainer: AppColors.nightSurface,
      onSecondaryContainer: AppColors.nightText,
      surface: AppColors.night,
      onSurface: AppColors.nightText,
      onSurfaceVariant: AppColors.nightMuted,
      surfaceContainer: AppColors.nightSurface,
      surfaceContainerLow: AppColors.nightSurface,
      surfaceContainerHigh: AppColors.nightSurface,
      surfaceContainerHighest: AppColors.nightIdle,
    ),
    leaf: LeafColors.dark,
  );

  static ColorScheme _scheme(Brightness brightness) =>
      ColorScheme.fromSeed(seedColor: AppColors.teal, brightness: brightness);

  static ThemeData _build(
    ColorScheme scheme, {
    required LeafColors leaf,
  }) => ThemeData(
    fontFamily: appFont,
    colorScheme: scheme,
    extensions: [leaf],
    scaffoldBackgroundColor: scheme.surface,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: scheme.surfaceContainerHigh,
      border: _fieldBorder(BorderSide.none),
      enabledBorder: _fieldBorder(BorderSide.none),
      focusedBorder: _fieldBorder(BorderSide(color: scheme.primary, width: 2)),
      errorBorder: _fieldBorder(BorderSide(color: scheme.error)),
      focusedErrorBorder: _fieldBorder(
        BorderSide(color: scheme.error, width: 2),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide.none,
      color: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.primaryContainer
            : scheme.surfaceContainerHigh,
      ),
      labelStyle: TextStyle(
        fontFamily: appFont,
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.onPrimaryContainer
              : scheme.onSurface,
        ),
      ),
      checkmarkColor: scheme.onPrimaryContainer,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: flatButtonStyle(
        fill: scheme.primaryContainer,
        onFill: scheme.onPrimaryContainer,
        idle: scheme.surfaceContainerHighest,
        onIdle: scheme.onSurfaceVariant,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: flatButtonStyle(
        fill: scheme.surfaceContainerHighest,
        onFill: scheme.onSurface,
        idle: scheme.surfaceContainerHigh,
        onIdle: scheme.onSurfaceVariant,
      ),
    ),
  );

  static OutlineInputBorder _fieldBorder(BorderSide side) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(18),
    borderSide: side,
  );
}
