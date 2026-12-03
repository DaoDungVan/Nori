import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/display_text.dart';
import '../models/sleep.dart';
import '../wellbeing_controller.dart';
import 'sleep_form.dart';

/// Last night's times again: one tap on how it was records the day.
class RepeatNight extends StatelessWidget {
  const RepeatNight({required this.wellbeing, required this.last, super.key});

  final WellbeingController wellbeing;
  final Sleep last;

  Future<void> _record(BuildContext context, int quality) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await wellbeing.repeatLastNight(quality);
    } on ApiException catch (exception) {
      messenger.showSnackBar(
        SnackBar(content: Text(apiErrorText(l10n, exception.error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String clock(DateTime time) =>
        clockText(TimeOfDay.fromDateTime(time.toLocal()));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Text(l10n.sleepRepeat(clock(last.bedAt), clock(last.wokeAt))),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (var quality = 1; quality <= 5; quality++)
              ActionChip(
                key: ValueKey('repeat-$quality'),
                label: Text(qualityLabel(l10n, quality)),
                onPressed: () => _record(context, quality),
              ),
          ],
        ),
      ],
    );
  }
}
