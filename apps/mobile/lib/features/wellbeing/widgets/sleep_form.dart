import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../models/sleep.dart';
import '../wellbeing_controller.dart';

/// 7:05 as "07:05".
String clockText(TimeOfDay time) =>
    '${'${time.hour}'.padLeft(2, '0')}:${'${time.minute}'.padLeft(2, '0')}';

String qualityLabel(AppLocalizations l10n, int quality) => switch (quality) {
  1 => l10n.quality1,
  2 => l10n.quality2,
  3 => l10n.quality3,
  4 => l10n.quality4,
  _ => l10n.quality5,
};

/// When the user went to bed and woke up, and how it was.
class SleepForm extends StatefulWidget {
  const SleepForm({required this.wellbeing, this.sleep, super.key});

  final WellbeingController wellbeing;
  final Sleep? sleep;

  @override
  State<SleepForm> createState() => _SleepFormState();
}

class _SleepFormState extends State<SleepForm> {
  late TimeOfDay _bed = _timeOf(widget.sleep?.bedAt, 23);
  late TimeOfDay _wake = _timeOf(widget.sleep?.wokeAt, 7);
  late int _quality = widget.sleep?.quality ?? 3;

  /// The day it was opened for, even if another is shown meanwhile.
  late final DateTime _day = widget.wellbeing.day.date;

  static TimeOfDay _timeOf(DateTime? time, int fallbackHour) => time == null
      ? TimeOfDay(hour: fallbackHour, minute: 0)
      : TimeOfDay.fromDateTime(time);

  DateTime _on(int dayOffset, TimeOfDay time) => DateTime(
    _day.year,
    _day.month,
    _day.day + dayOffset,
    time.hour,
    time.minute,
  );

  Future<void> _save() {
    final woke = _on(0, _wake);
    final sameDay = _on(0, _bed);
    // A bed time that is not before waking was the evening before.
    final bed = sameDay.isBefore(woke) ? sameDay : _on(-1, _bed);
    return widget.wellbeing.saveSleep(
      Sleep(
        id: widget.sleep?.id ?? '',
        bedAt: bed,
        wokeAt: woke,
        quality: _quality,
      ),
    );
  }

  Widget _time(
    String label,
    TimeOfDay value,
    ValueChanged<TimeOfDay> onPicked, {
    String? error,
  }) => FormField<void>(
    validator: (_) => error,
    builder: (field) => InputDecorator(
      decoration: InputDecoration(labelText: label, errorText: field.errorText),
      child: InkWell(
        onTap: () async {
          final picked = await showTimePicker(
            context: context,
            initialTime: value,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(alwaysUse24HourFormat: true),
              child: child!,
            ),
          );
          if (picked != null && mounted) setState(() => onPicked(picked));
        },
        child: Text(
          clockText(value),
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FormSheet(
      title: l10n.sleepTitle,
      onSubmit: _save,
      children: [
        _time(l10n.sleepBedLabel, _bed, (time) => _bed = time),
        _time(
          l10n.sleepWakeLabel,
          _wake,
          (time) => _wake = time,
          error: _bed == _wake ? l10n.sleepSameTime : null,
        ),
        Text(l10n.sleepQualityLabel),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (var quality = 1; quality <= 5; quality++)
              ChoiceChip(
                label: Text(qualityLabel(l10n, quality)),
                selected: _quality == quality,
                onSelected: (_) => setState(() => _quality = quality),
              ),
          ],
        ),
      ],
    );
  }
}
