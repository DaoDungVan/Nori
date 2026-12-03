import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/display_text.dart';
import '../../widgets/form_sheet.dart';
import '../../widgets/motion/counting_number.dart';
import '../../widgets/record_list.dart';
import '../../widgets/screen_header.dart';
import '../home/day_controller.dart';
import '../home/widgets/day_records.dart';
import '../home/widgets/day_scroll.dart';
import '../training/training_controller.dart';
import '../training/widgets/plan_card.dart';
import '../training/widgets/training_card.dart';
import '../wellbeing/advice.dart';
import '../wellbeing/wellbeing_controller.dart';
import 'widgets/body_figure.dart';
import 'widgets/exercise_form.dart';

class WorkoutView extends StatelessWidget {
  const WorkoutView({
    required this.day,
    required this.training,
    required this.api,
    required this.wellbeing,
    super.key,
  });

  final DayController day;
  final TrainingController training;
  final ApiClient api;
  final WellbeingController wellbeing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return DayScroll(
      day: day,
      header: ScreenHeader(
        eyebrow: MaterialLocalizations.of(context).formatFullDate(day.date),
        title: l10n.tabWorkout,
      ),
      children: [
        ListenableBuilder(
          listenable: wellbeing,
          builder: (context, _) {
            final tired = day.isToday && isTired(wellbeing.sleep);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                TrainingCard(training: training, api: api, tired: tired),
                PlanCard(training: training, day: day, api: api, tired: tired),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        CountingNumber(
          value: day.activeMinutes,
          format: l10n.minutesValue,
          style: theme.textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -1,
          ),
        ),
        Text(
          // Calories are optional: none entered is not the same as zero.
          day.workouts.any((workout) => workout.caloriesBurnedKcal != null)
              ? '${l10n.kcalValue(formatNumber(day.burnedKcal))} · '
                    '${l10n.estimateNote}'
              : l10n.kcalNotEntered,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        BodyFigure(trained: day.trainedGroups),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => showFormSheet(context, ExerciseForm(day: day)),
          icon: const Icon(Icons.add),
          label: Text(l10n.addWorkout),
        ),
        const SizedBox(height: 24),
        if (day.workouts.isEmpty)
          Text(l10n.workoutEmpty, textAlign: TextAlign.center)
        else
          RecordList(
            title: l10n.workoutsTitle,
            records: [
              for (final workout in day.workouts)
                workoutRecord(context, day, workout),
            ],
          ),
      ],
    );
  }
}
