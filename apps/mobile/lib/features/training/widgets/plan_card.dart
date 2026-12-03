import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../home/day_controller.dart';
import '../../home/widgets/today/section_card.dart';
import '../catalog/exercise_catalog.dart';
import '../catalog/exercise_text.dart';
import '../training_controller.dart';
import 'session/session_page.dart';
import 'training_labels.dart';

/// What is to be done today. Stays after the app is closed.
class PlanCard extends StatelessWidget {
  const PlanCard({
    required this.training,
    required this.day,
    required this.api,
    this.tired = false,
    super.key,
  });

  final TrainingController training;
  final DayController day;
  final ApiClient api;

  /// Last night was short or poor.
  final bool tired;

  Future<void> _clear(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final agreed = await confirm(
      context,
      question: l10n.todayPlanClearQuestion,
      action: l10n.delete,
    );
    if (agreed) await training.clearPlan();
  }

  void _start(BuildContext context) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => SessionPage(training: training, day: day, api: api),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: training,
      builder: (context, _) => SectionCard(
        title: l10n.todayPlanTitle,
        children: [
          if (training.plan.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(l10n.todayPlanEmpty),
            )
          else ...[
            if (tired && !training.light)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 6,
                  children: [
                    Text(l10n.tiredToday),
                    FilledButton.tonal(
                      onPressed: training.lighten,
                      child: Text(l10n.planLighten),
                    ),
                  ],
                ),
              ),
            if (training.light)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(l10n.planLightNote),
              ),
            for (final MapEntry(key: id, value: times) in training.plan.entries)
              if (exerciseById(id) case final exercise?)
                ListTile(
                  title: Text(exerciseText(l10n, id).$1),
                  subtitle: Text(
                    plannedText(l10n, exercise, training.planPrefs, times),
                  ),
                  trailing: IconButton(
                    tooltip: l10n.todayPlanRemove,
                    onPressed: () => training.remove(id),
                    icon: const Icon(Icons.close),
                  ),
                ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 4,
                children: [
                  FilledButton.icon(
                    onPressed: () => _start(context),
                    icon: const Icon(Icons.play_arrow),
                    label: Text(l10n.startSession),
                  ),
                  TextButton(
                    onPressed: () => _clear(context),
                    child: Text(l10n.todayPlanClear),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
