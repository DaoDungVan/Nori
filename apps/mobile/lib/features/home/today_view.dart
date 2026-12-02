import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/display_text.dart';
import '../../widgets/form_sheet.dart';
import '../../widgets/mascot/nori_mascot.dart';
import '../nutrition/widgets/goal_form.dart';
import 'day_controller.dart';
import 'widgets/date_switcher.dart';
import 'widgets/day_scroll.dart';
import 'widgets/day_timeline.dart';
import 'widgets/energy_leaves.dart';
import 'widgets/insight_card.dart';

class TodayView extends StatelessWidget {
  const TodayView({required this.day, required this.onShowBody, super.key});

  final DayController day;

  /// Opens the training tab, where the body figure is.
  final VoidCallback onShowBody;

  /// How the energy left comes out of the target, in words and numbers.
  String _sum(AppLocalizations l10n) {
    final target = day.goal?.dailyCalorieTargetKcal;
    if (target == null) return l10n.estimateNote;
    final burned = day.burnedKcal;
    final budget = burned == 0
        ? l10n.budgetGoal(formatNumber(target))
        : l10n.budgetWithWorkout(formatNumber(target), formatNumber(burned));
    final eaten = formatNumber(day.eatenKcal);
    final left = target + burned - day.eatenKcal;
    return left < 0
        ? l10n.sumOver(budget, eaten, formatNumber(-left))
        : l10n.sumLeft(budget, eaten, formatNumber(left));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final trained = day.trainedGroups;

    return DayScroll(
      day: day,
      header: DateSwitcher(day: day),
      children: [
        EnergyLeaves(
          eaten: day.eatenKcal,
          burned: day.burnedKcal,
          target: day.goal?.dailyCalorieTargetKcal,
          trained: trained.length,
          onShowBody: onShowBody,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 6),
          child: Text(
            _sum(l10n),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (day.goal == null)
          TextButton(
            onPressed: () => showFormSheet(context, GoalForm(day: day)),
            child: Text(l10n.setGoal),
          ),
        if (trained.isNotEmpty) ...[
          const SizedBox(height: 6),
          InsightCard(
            trained: trained,
            today: day.isToday,
            onShowBody: onShowBody,
          ),
        ],
        const SizedBox(height: 12),
        if (day.meals.isNotEmpty || day.workouts.isNotEmpty)
          DayTimeline(day: day)
        else ...[
          Center(child: NoriMascot(label: l10n.mascotLabel, size: 120)),
          const SizedBox(height: 8),
          Text(
            l10n.todayEmptyTitle,
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          Text(l10n.todayEmptyBody, textAlign: TextAlign.center),
        ],
      ],
    );
  }
}
