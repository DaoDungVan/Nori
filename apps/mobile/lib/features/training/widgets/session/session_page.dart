import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../api/api_client.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/breakpoints.dart';
import '../../../../widgets/confirm_dialog.dart';
import '../../../../widgets/form_sheet.dart';
import '../../../body/body_api.dart';
import '../../../home/day_controller.dart';
import '../../catalog/exercise_catalog.dart';
import '../../models/catalog_exercise.dart';
import '../../session_math.dart';
import '../../session_record.dart';
import '../../training_controller.dart';
import '../training_labels.dart';
import '../warning_text.dart';
import 'finish_form.dart';
import 'session_bar.dart';
import 'session_tile.dart';

/// Doing today's plan: a timer, a rest countdown and a tick for every set.
class SessionPage extends StatefulWidget {
  const SessionPage({
    required this.training,
    required this.day,
    required this.api,
    super.key,
  });

  final TrainingController training;
  final DayController day;
  final ApiClient api;

  @override
  State<SessionPage> createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage> {
  static const _restSeconds = 60;

  late final List<(CatalogExercise, int)> _plan = [
    for (final MapEntry(:key, :value) in widget.training.plan.entries)
      if (exerciseById(key) case final exercise?) (exercise, value),
  ];

  /// As they were when the session began.
  late final _prefs = widget.training.planPrefs;
  final _done = <int, Set<int>>{};
  final _started = DateTime.now();
  late final Timer _clock;
  int _rest = 0;
  double? _weightKg;

  @override
  void initState() {
    super.initState();
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_rest > 0) _rest--;
      });
    });
    unawaited(_loadWeight());
  }

  Future<void> _loadWeight() async {
    try {
      final profile = await BodyApi(widget.api).profile();
      if (mounted) setState(() => _weightKg = profile?.input.weightKg);
    } on ApiException {
      // The session is then saved without calories.
    }
  }

  @override
  void dispose() {
    _clock.cancel();
    super.dispose();
  }

  /// The planned minutes of a timed exercise, or its sets with their rest.
  int? _kcal(CatalogExercise exercise, int times) {
    final weight = _weightKg;
    if (weight == null) return null;
    final minutes = exercise.inSets
        ? plannedSets(_prefs, times) * minutesPerSet
        : plannedMinutes(exercise, _prefs, times);
    return estimateKcal([(exercise, 1)], weightKg: weight, minutes: minutes);
  }

  bool get _anyDone => _done.values.any((parts) => parts.isNotEmpty);

  void _tick(CatalogExercise exercise, int part, bool ticked) => setState(() {
    final parts = _done.putIfAbsent(exercise.id, () => {});
    ticked ? parts.add(part) : parts.remove(part);
    // A rest follows a set, not a timed exercise.
    _rest = ticked && exercise.inSets ? _restSeconds : 0;
  });

  Future<void> _finish() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    if (!_anyDone) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.sessionNothing)));
      return;
    }
    var saved = false;
    final elapsed = DateTime.now().difference(_started).inSeconds;
    await showFormSheet(
      context,
      FinishForm(
        minutes: (elapsed / 60).ceil().clamp(1, 1440),
        hasWeight: _weightKg != null,
        onSave: (minutes) async {
          await widget.day.addWorkout(
            sessionRecord(
              l10n,
              plan: _plan,
              done: _done,
              prefs: _prefs,
              minutes: minutes,
              weightKg: _weightKg,
            ),
          );
          saved = true;
        },
      ),
    );
    if (!saved || !mounted) return;
    await widget.training.clearPlan();
    navigator.pop();
  }

  Future<void> _leave() async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final agreed = await confirm(
      context,
      question: l10n.sessionLeave,
      action: l10n.sessionLeaveAction,
    );
    if (agreed && mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final elapsed = DateTime.now().difference(_started);
    final clock =
        '${'${elapsed.inMinutes}'.padLeft(2, '0')}:'
        '${'${elapsed.inSeconds % 60}'.padLeft(2, '0')}';

    return PopScope(
      canPop: !_anyDone,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_leave());
      },
      child: Scaffold(
        appBar: AppBar(title: Text('${l10n.sessionTitle} · $clock')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Breakpoints.column),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                for (final (exercise, times) in _plan)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SessionTile(
                      exercise: exercise,
                      planned: plannedText(l10n, exercise, _prefs, times),
                      kcal: _kcal(exercise, times),
                      parts: exercise.inSets ? plannedSets(_prefs, times) : 1,
                      done: _done[exercise.id] ?? const {},
                      onChanged: (part, ticked) =>
                          _tick(exercise, part, ticked),
                    ),
                  ),
                WarningText(
                  l10n.exerciseStop,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SessionBar(
          rest: _rest,
          onSkipRest: () => setState(() => _rest = 0),
          onFinish: _finish,
        ),
      ),
    );
  }
}
