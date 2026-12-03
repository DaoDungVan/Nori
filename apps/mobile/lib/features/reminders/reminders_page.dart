import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/breakpoints.dart';
import '../../widgets/soft_card.dart';
import '../training/models/training_prefs.dart';
import '../training/storage/prefs_storage.dart';
import '../training/widgets/warning_text.dart';
import 'models/reminder.dart';
import 'reminders.dart';
import 'storage/reminder_storage.dart';
import 'widgets/reminder_tile.dart';

enum _Problem { denied, failed }

/// Switching reminders on and off and picking their times.
class RemindersPage extends StatefulWidget {
  const RemindersPage({
    required this.userId,
    this.reminders = const Reminders(),
    super.key,
  });

  final String userId;
  final Reminders reminders;

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  ReminderSettings? _settings;
  TrainingPrefs? _prefs;
  _Problem? _problem;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final settings = await ReminderStorage(widget.userId).read();
    TrainingPrefs? prefs;
    try {
      prefs = await PrefsStorage(widget.userId).read();
    } on Object {
      // Unreadable answers: the days of a beginner are used.
    }
    if (!mounted) return;
    setState(() {
      _settings = settings ?? const ReminderSettings();
      _prefs = prefs;
    });
  }

  /// [turningOn] asks the phone for permission first.
  Future<void> _apply(ReminderSettings next, {bool turningOn = false}) async {
    setState(() => _problem = null);
    if (turningOn) {
      var allowed = false;
      try {
        allowed = await widget.reminders.notifier.askPermission();
      } on Object {
        if (mounted) setState(() => _problem = _Problem.failed);
        return;
      }
      if (!mounted) return;
      if (!allowed) {
        setState(() => _problem = _Problem.denied);
        return;
      }
    }
    setState(() => _settings = next);
    await ReminderStorage(widget.userId).write(next);
    final done = await widget.reminders.sync(widget.userId);
    if (!done && mounted) setState(() => _problem = _Problem.failed);
  }

  Future<void> _pickTime(ReminderKind kind) async {
    final reminder = _settings!.of(kind);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: reminder.hour, minute: reminder.minute),
    );
    if (picked == null || !mounted) return;
    await _apply(
      _settings!.change(
        kind,
        reminder.copyWith(hour: picked.hour, minute: picked.minute),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = _settings;
    final supported = widget.reminders.notifier.supported;
    final days = Reminders.workoutDays(_prefs);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.remindersTitle)),
      body: settings == null
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: Breakpoints.column),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    if (!supported) WarningText(l10n.remindersPhoneOnly),
                    if (_problem case final problem?)
                      WarningText(
                        problem == _Problem.denied
                            ? l10n.remindersDenied
                            : l10n.remindersFailed,
                      ),
                    SwitchListTile(
                      title: Text(l10n.remindersAll),
                      value: settings.allOn,
                      onChanged: supported
                          ? (on) => _apply(settings.turnAll(on), turningOn: on)
                          : null,
                    ),
                    for (final kind in ReminderKind.values)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: SoftCard(
                          child: ReminderTile(
                            kind: kind,
                            reminder: settings.of(kind),
                            workoutDays: days,
                            onSwitch: supported
                                ? (on) => _apply(
                                    settings.change(
                                      kind,
                                      settings.of(kind).copyWith(on: on),
                                    ),
                                    turningOn: on,
                                  )
                                : null,
                            onPickTime: supported
                                ? () => _pickTime(kind)
                                : null,
                          ),
                        ),
                      ),
                    Text(
                      l10n.remindersNote,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
