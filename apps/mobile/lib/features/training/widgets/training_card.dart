import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/widgets/today/section_card.dart';
import '../catalog/exercise_catalog.dart';
import '../training_controller.dart';
import 'library_page.dart';
import 'prefs_page.dart';
import 'today_suggestion.dart';
import 'week_plan.dart';

/// The week's schedule and what it suggests for today.
class TrainingCard extends StatelessWidget {
  const TrainingCard({
    required this.training,
    required this.api,
    this.tired = false,
    super.key,
  });

  final TrainingController training;
  final ApiClient api;

  /// Last night was short or poor.
  final bool tired;

  void _push(BuildContext context, Widget page) =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (context) => page));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: training,
      builder: (context, _) {
        final prefs = training.prefs;

        return SectionCard(
          title: l10n.planTitle,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 10,
                children: [
                  if (!training.loaded)
                    const Center(child: CircularProgressIndicator())
                  else if (prefs == null) ...[
                    if (tired) Text(l10n.tiredToday),
                    Text(l10n.planIntro),
                    FilledButton(
                      onPressed: () =>
                          _push(context, PrefsPage(training: training)),
                      child: Text(l10n.planCreate),
                    ),
                  ] else if (prefs.needsAdvice)
                    Text(l10n.planBlocked)
                  else ...[
                    WeekPlan(prefs: prefs),
                    TodaySuggestion(
                      training: training,
                      prefs: prefs,
                      tired: tired,
                    ),
                  ],
                  OutlinedButton.icon(
                    onPressed: () => _push(
                      context,
                      LibraryPage(training: training, api: api, tired: tired),
                    ),
                    icon: const Icon(Icons.menu_book_outlined),
                    label: Text(l10n.libraryCount(exerciseCatalog.length)),
                  ),
                  if (prefs != null)
                    TextButton(
                      onPressed: () =>
                          _push(context, PrefsPage(training: training)),
                      child: Text(l10n.planEdit),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
