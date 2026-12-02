import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/leaf_colors.dart';
import '../../../../widgets/display_text.dart';
import '../../../nutrition/meal_history.dart';

/// One day of the week chart, with its piece of the target line.
class WeekBar extends StatelessWidget {
  const WeekBar({
    required this.day,
    required this.top,
    required this.target,
    required this.shown,
    required this.tone,
    super.key,
  });

  static const _plot = 120.0;

  final DayEnergy day;

  /// The amount at the top of the plot.
  final double top;
  final int? target;

  /// The day the screen is about.
  final bool shown;
  final LeafTone tone;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final kcal = day.kcal;
    final target = this.target;
    // Sunday is 7; the Vietnamese week names Monday "T2".
    final weekday = day.date.weekday == DateTime.sunday
        ? 'CN'
        : 'T${day.date.weekday + 1}';
    final amount = kcal == null
        ? l10n.weekNoData
        : l10n.kcalValue(formatNumber(kcal));
    final label = '$weekday ${day.date.day}/${day.date.month}: $amount';
    final small = theme.textTheme.labelSmall?.copyWith(
      color: shown
          ? theme.colorScheme.onSurface
          : theme.colorScheme.onSurfaceVariant,
      fontWeight: shown ? FontWeight.w700 : FontWeight.w400,
    );

    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        container: true,
        excludeSemantics: true,
        label: label,
        child: Column(
          children: [
            SizedBox(
              // The full column, so that the target line has no gaps.
              width: double.infinity,
              height: _plot + 20,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  if (target != null)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: target / top * _plot,
                      child: Container(
                        height: 1.5,
                        color: theme.colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.45,
                        ),
                      ),
                    ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (shown || kcal == null)
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            kcal == null ? '—' : formatNumber(kcal),
                            style: small,
                          ),
                        ),
                      if (kcal != null)
                        Container(
                          width: 18,
                          height: kcal / top * _plot,
                          decoration: BoxDecoration(
                            color: shown ? tone.fill : tone.wave,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(weekday, style: small),
            ),
          ],
        ),
      ),
    );
  }
}
