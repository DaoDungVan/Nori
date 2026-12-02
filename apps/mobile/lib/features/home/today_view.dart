import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/breakpoints.dart';
import '../nutrition/meal_history.dart';
import '../wellbeing/wellbeing_controller.dart';
import '../wellbeing/widgets/wellbeing_card.dart';
import 'day_controller.dart';
import 'widgets/date_switcher.dart';
import 'widgets/day_scroll.dart';
import 'widgets/insight_card.dart';
import 'widgets/today/energy_hero.dart';
import 'widgets/today/frequent_card.dart';
import 'widgets/today/meal_card.dart';
import 'widgets/today/today_header.dart';
import 'widgets/today/week_chart.dart';
import 'widgets/today/workout_card.dart';

class TodayView extends StatelessWidget {
  const TodayView({
    required this.name,
    required this.day,
    required this.wellbeing,
    required this.onShowBody,
    super.key,
  });

  final String name;
  final DayController day;
  final WellbeingController wellbeing;

  /// Opens the training tab, where the body figure is.
  final VoidCallback onShowBody;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wide = Breakpoints.isWide(context);
    final trained = day.trainedGroups;
    final frequent = frequentMeals(day.recentMeals);

    final hero = EnergyHero(day: day);
    final week = WeekChart(
      days: dailyEnergy(day.recentMeals, day.date),
      target: day.goal?.dailyCalorieTargetKcal,
    );
    final meals = MealCard(day: day);
    final checkIn = WellbeingCard(wellbeing: wellbeing);
    final training = [
      WorkoutCard(day: day),
      if (trained.isNotEmpty)
        InsightCard(
          trained: trained,
          today: day.isToday,
          onShowBody: onShowBody,
        ),
    ];
    final again = [
      if (frequent.isNotEmpty) FrequentCard(day: day, meals: frequent),
    ];

    return DayScroll(
      day: day,
      maxWidth: wide ? Breakpoints.dashboard : Breakpoints.column,
      header: TodayHeader(
        greeting: l10n.greetingName(name),
        date: day.date,
        switcher: DateSwitcher(day: day),
      ),
      children: [
        if (wide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Expanded(flex: 17, child: _stack([hero, checkIn, week])),
              Expanded(flex: 11, child: _stack([meals, ...training, ...again])),
            ],
          )
        else
          _stack([hero, checkIn, meals, ...training, week, ...again]),
      ],
    );
  }

  static Widget _stack(List<Widget> cards) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 16,
    children: cards,
  );
}
