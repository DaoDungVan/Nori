import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../api/api_client.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/breakpoints.dart';
import '../../../../widgets/confirm_dialog.dart';
import '../../../../widgets/display_text.dart';
import '../../../body/body_api.dart';
import '../../../home/day_controller.dart';
import '../../models/catalog_exercise.dart';
import '../../session_record.dart';
import '../../training_controller.dart';
import '../training_labels.dart';
import '../warning_text.dart';
import 'session_bar.dart';
import 'session_plan.dart';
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

  late final _plan = SessionPlan(
    widget.training.plan,
    widget.training.planPrefs,
  );
  final _done = <int, Set<int>>{};
  final _started = DateTime.now();

  /// When the last part was ticked or the session was ended; the clock stands
  /// still from then.
  DateTime? _ended;
  bool _saving = false;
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

  Duration get _elapsed => (_ended ?? DateTime.now()).difference(_started);

  bool get _anyDone => _done.values.any((parts) => parts.isNotEmpty);

  void _tick(CatalogExercise exercise, int part, bool ticked) => setState(() {
    final parts = _done.putIfAbsent(exercise.id, () => {});
    ticked ? parts.add(part) : parts.remove(part);
    _ended = _plan.allDone(_done) ? DateTime.now() : null;
    // A rest follows a set, not a timed exercise or the last one.
    _rest = ticked && exercise.inSets && _ended == null ? _restSeconds : 0;
  });

  /// Saves at once with the time on the clock; the record can be changed later.
  Future<void> _finish() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    // The newest message replaces one still showing.
    void say(String text) => messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
    if (_saving || !_anyDone) {
      if (!_saving) say(l10n.sessionNothing);
      return;
    }

    setState(() {
      _saving = true;
      _ended ??= DateTime.now();
      _rest = 0;
    });
    final minutes = (_elapsed.inSeconds / 60).ceil().clamp(1, 1440);
    try {
      await widget.day.addWorkout(
        sessionRecord(
          l10n,
          plan: _plan.items,
          done: _done,
          prefs: _plan.prefs,
          minutes: minutes,
          weightKg: _weightKg,
        ),
      );
    } on ApiException catch (exception) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        if (!_plan.allDone(_done)) _ended = null;
      });
      say(apiErrorText(l10n, exception.error));
      return;
    }
    await widget.training.clearPlan();
    if (!mounted) return;
    say(l10n.sessionSaved(minutes));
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
    final clock = clockLabel(_elapsed);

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
                for (final (exercise, times) in _plan.items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SessionTile(
                      exercise: exercise,
                      planned: plannedText(l10n, exercise, _plan.prefs, times),
                      kcal: _plan.kcal(exercise, times, _weightKg),
                      parts: _plan.parts(exercise, times),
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
