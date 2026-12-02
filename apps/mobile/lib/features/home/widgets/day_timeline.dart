import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/record_list.dart';
import '../day_controller.dart';
import 'day_records.dart';

/// The meals and workouts of a day in the order they happened.
class DayTimeline extends StatelessWidget {
  const DayTimeline({required this.day, super.key});

  final DayController day;

  @override
  Widget build(BuildContext context) {
    final records = [
      for (final meal in day.meals) mealRecord(context, day, meal),
      for (final workout in day.workouts) workoutRecord(context, day, workout),
    ]..sort((a, b) => a.time.compareTo(b.time));

    return RecordList(
      title: AppLocalizations.of(context).timelineTitle,
      records: records,
    );
  }
}
