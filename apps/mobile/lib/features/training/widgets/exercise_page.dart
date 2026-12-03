import 'dart:async';

import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/breakpoints.dart';
import '../../body/body_api.dart';
import '../../exercise/muscle_labels.dart';
import '../../exercise/widgets/body_figure.dart';
import '../catalog/exercise_text.dart';
import '../models/catalog_exercise.dart';
import '../motion/exercise_motions.dart';
import '../motion/motion_figure.dart';
import '../session_math.dart';
import '../training_controller.dart';
import 'training_labels.dart';
import 'warning_text.dart';

/// How to do one exercise, which muscles work and what it loads.
class ExercisePage extends StatelessWidget {
  const ExercisePage({
    required this.training,
    required this.exercise,
    required this.api,
    this.tired = false,
    super.key,
  });

  final TrainingController training;
  final CatalogExercise exercise;
  final ApiClient api;

  /// Last night was short or poor.
  final bool tired;

  Future<void> _add(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await training.add(exercise.id, tired: tired);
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
                if (tired) ...[
                  Text(l10n.tiredToday, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 12),
                ],
                if (exerciseMotions[exercise.id] case final motion?) ...[
                  MotionFigure(motion: motion, label: l10n.motionLabel(name)),
                  Text(
                    l10n.motionNote,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                ],
                Text(how, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 8),
                _Calories(api: api, exercise: exercise),
                if (exerciseAvoid(l10n, exercise.id) case final avoid?) ...[
                  const SizedBox(height: 8),
                  WarningText(avoid),
                ],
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
                  WarningText(
                    l10n.exerciseStrains(
                      [
                        for (final area in exercise.strains)
                          soreLabel(l10n, area),
                      ].join(', '),
                    ),
                  ),
                const SizedBox(height: 4),
                WarningText(
                  l10n.exerciseStop,
                  style: theme.textTheme.bodySmall,
                ),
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

/// What 15 minutes of it burns for this body, once the weight is known.
class _Calories extends StatefulWidget {
  const _Calories({required this.api, required this.exercise});

  final ApiClient api;
  final CatalogExercise exercise;

  @override
  State<_Calories> createState() => _CaloriesState();
}

class _CaloriesState extends State<_Calories> {
  static const _minutes = 15;

  double? _weightKg;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      final profile = await BodyApi(widget.api).profile();
      if (!mounted) return;
      setState(() {
        _weightKg = profile?.input.weightKg;
        _loaded = true;
      });
    } on ApiException {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weight = _weightKg;
    if (!_loaded) return const SizedBox.shrink();
    if (weight == null) return Text(l10n.exerciseKcalNoWeight);

    final kcal = estimateKcal(
      [(widget.exercise, 1)],
      weightKg: weight,
      minutes: _minutes,
    );
    return Text(
      l10n.exerciseKcal(
        kcal,
        _minutes,
        weight.toStringAsFixed(1).replaceAll('.0', '').replaceAll('.', ','),
      ),
      style: Theme.of(context).textTheme.titleMedium,
    );
  }
}
