import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/breakpoints.dart';
import '../../exercise/muscle_labels.dart';
import '../../exercise/widgets/body_figure.dart';
import '../catalog/exercise_text.dart';
import '../models/catalog_exercise.dart';
import '../training_controller.dart';
import 'training_labels.dart';

/// How to do one exercise, which muscles work and what it loads.
class ExercisePage extends StatelessWidget {
  const ExercisePage({
    required this.training,
    required this.exercise,
    super.key,
  });

  final TrainingController training;
  final CatalogExercise exercise;

  Future<void> _add(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await training.add(exercise.id);
    messenger.showSnackBar(SnackBar(content: Text(l10n.addedToToday)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final (name, how) = exerciseText(l10n, exercise.id);

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.column),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(how, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 16),
                BodyFigure(
                  trained: exercise.groups.toSet(),
                  caption: l10n.exerciseGroups(
                    [
                      for (final group in exercise.groups)
                        muscleLabel(l10n, group),
                    ].join(', '),
                  ),
                ),
                const SizedBox(height: 12),
                if (exercise.strains.isNotEmpty)
                  Text(
                    l10n.exerciseStrains(
                      [
                        for (final area in exercise.strains)
                          soreLabel(l10n, area),
                      ].join(', '),
                    ),
                  ),
                Text(l10n.exerciseStop, style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => _add(context),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.addToToday),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
