import 'package:flutter/material.dart';

import 'app_colors.dart';

/// The colours of one leaf: its water, the wave behind, the empty part and the
/// figure written under it.
class LeafTone {
  const LeafTone({
    required this.fill,
    required this.wave,
    required this.empty,
    required this.text,
  });

  final Color fill;
  final Color wave;
  final Color empty;
  final Color text;

  static LeafTone mix(LeafTone a, LeafTone b, double t) => LeafTone(
    fill: Color.lerp(a.fill, b.fill, t)!,
    wave: Color.lerp(a.wave, b.wave, t)!,
    empty: Color.lerp(a.empty, b.empty, t)!,
    text: Color.lerp(a.text, b.text, t)!,
  );
}

/// One fixed colour for each measure, wherever it appears.
class LeafColors extends ThemeExtension<LeafColors> {
  const LeafColors({
    required this.remaining,
    required this.eating,
    required this.training,
    required this.outline,
  });

  static const light = LeafColors(
    remaining: LeafTone(
      fill: AppColors.cheek,
      wave: AppColors.mint,
      empty: AppColors.paleLeaf,
      text: AppColors.tealDeep,
    ),
    eating: LeafTone(
      fill: AppColors.amber,
      wave: AppColors.amberWave,
      empty: AppColors.amberPale,
      text: AppColors.amberDeep,
    ),
    training: LeafTone(
      fill: AppColors.blue,
      wave: AppColors.blueWave,
      empty: AppColors.bluePale,
      text: AppColors.blueDeep,
    ),
    outline: AppColors.ink,
  );

  static const dark = LeafColors(
    remaining: LeafTone(
      fill: AppColors.waterBright,
      wave: AppColors.limb,
      empty: AppColors.nightIdle,
      text: AppColors.waterBright,
    ),
    eating: LeafTone(
      fill: AppColors.amberNight,
      wave: AppColors.amberDeep,
      empty: AppColors.amberDark,
      text: AppColors.amberNight,
    ),
    training: LeafTone(
      fill: AppColors.blueNight,
      wave: AppColors.blueDeep,
      empty: AppColors.blueDark,
      text: AppColors.blueNight,
    ),
    outline: AppColors.mint,
  );

  final LeafTone remaining;
  final LeafTone eating;
  final LeafTone training;
  final Color outline;

  static LeafColors of(BuildContext context) =>
      Theme.of(context).extension<LeafColors>() ?? light;

  @override
  LeafColors copyWith() => this;

  @override
  LeafColors lerp(LeafColors? other, double t) {
    if (other == null) return this;
    return LeafColors(
      remaining: LeafTone.mix(remaining, other.remaining, t),
      eating: LeafTone.mix(eating, other.eating, t),
      training: LeafTone.mix(training, other.training, t),
      outline: Color.lerp(outline, other.outline, t)!,
    );
  }
}
