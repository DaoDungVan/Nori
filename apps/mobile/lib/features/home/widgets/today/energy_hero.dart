import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/leaf_colors.dart';
import '../../../../widgets/display_text.dart';
import '../../../../widgets/form_sheet.dart';
import '../../../../widgets/motion/counting_number.dart';
import '../../../../widgets/soft_card.dart';
import '../../../nutrition/over_target.dart';
import '../../../nutrition/widgets/goal_form.dart';
import '../../day_controller.dart';
import '../leaf/nori_gauge.dart';
import 'over_notice.dart';
import 'stat_tile.dart';

/// The one number of the day, the energy left, and where it comes from.
class EnergyHero extends StatelessWidget {
  const EnergyHero({required this.day, super.key});

  final DayController day;

  @override
  Widget build(BuildContext context) {
    final target = day.goal?.dailyCalorieTargetKcal;
    final burned = day.burnedKcal;
    final left = target == null ? null : target + burned - day.eatenKcal;
    final gauge = NoriGauge(
      level: left == null || left <= 0 ? 0 : left / (target! + burned),
      mood: overLevel(over: -(left ?? 0), target: target),
    );

    return SoftCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final side = constraints.maxWidth >= 460;
            final figures = _Figures(
              day: day,
              left: left,
              align: side
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
            );
            return side
                ? Row(
                    spacing: 24,
                    children: [
                      gauge,
                      Expanded(child: figures),
                    ],
                  )
                : Column(spacing: 8, children: [gauge, figures]);
          },
        ),
      ),
    );
  }
}

class _Figures extends StatelessWidget {
  const _Figures({required this.day, required this.left, required this.align});

  final DayController day;

  /// Null when no target is set.
  final int? left;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tones = LeafColors.of(context);
    final left = this.left;
    final burned = day.burnedKcal;
    final target = day.goal?.dailyCalorieTargetKcal;
    // Calories are optional on a workout: none entered is not zero.
    final burnedKnown = day.workouts.any((w) => w.caloriesBurnedKcal != null);
    final big = theme.textTheme.displayLarge?.copyWith(
      fontSize: 72,
      height: 1.1,
      fontWeight: FontWeight.w800,
      letterSpacing: -2,
    );
    final caption = switch (left) {
      null => l10n.noGoalCaption,
      < 0 => l10n.kcalOver,
      _ => l10n.kcalLeft,
    };

    final over = left == null || left >= 0 ? 0 : -left;
    final level = overLevel(over: over, target: target);
    // Over the target the number changes sign and takes the eating colour, so
    // that it is not read as energy left.
    final number = over > 0 ? big?.copyWith(color: tones.eating.text) : big;
    String shown(int value) => '${over > 0 ? '+' : ''}${formatNumber(value)}';

    return Column(
      crossAxisAlignment: align,
      children: [
        Semantics(
          container: true,
          excludeSemantics: true,
          label:
              '${left == null ? '' : '${formatNumber(left.abs())} '}$caption',
          child: Column(
            crossAxisAlignment: align,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: left == null
                    ? Text('—', style: big)
                    : CountingNumber(
                        value: left.abs(),
                        format: shown,
                        style: number,
                      ),
              ),
              Text(
                caption,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                l10n.estimateNote,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              StatTile(
                label: l10n.statTarget,
                value: target == null ? '—' : formatNumber(target),
              ),
              StatTile(
                label: l10n.statEaten,
                value: formatNumber(day.eatenKcal),
                dot: tones.eating.fill,
              ),
              StatTile(
                label: l10n.statBurned,
                value: burnedKnown ? '+${formatNumber(burned)}' : '—',
                dot: tones.training.fill,
              ),
            ],
          ),
        ),
        if (target != null && left != null) ...[
          const SizedBox(height: 8),
          Text(
            l10n.sumLine(
              burned > 0
                  ? l10n.sumGoalWithWorkout(
                      formatNumber(target),
                      formatNumber(burned),
                    )
                  : l10n.sumGoal(formatNumber(target)),
              formatNumber(day.eatenKcal),
              over > 0
                  ? l10n.sumOverResult(formatNumber(over))
                  : formatNumber(left),
            ),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (level != OverLevel.none) ...[
          const SizedBox(height: 12),
          OverNotice(level: level, over: over),
        ],
        if (target == null) ...[
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => showFormSheet(context, GoalForm(day: day)),
            child: Text(l10n.setGoal),
          ),
        ],
      ],
    );
  }
}
