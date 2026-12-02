import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/soft_card.dart';
import '../day_controller.dart';

/// Moves between days. There is nothing after today.
class DateSwitcher extends StatelessWidget {
  const DateSwitcher({required this.day, super.key});

  final DayController day;

  String _label(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (day.isToday) return l10n.tabToday;
    final now = DateTime.now();
    if (day.date == DateTime(now.year, now.month, now.day - 1)) {
      return l10n.yesterday;
    }
    return MaterialLocalizations.of(context).formatMediumDate(day.date);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SoftCard(
      radius: 32,
      child: Row(
        children: [
          IconButton(
            tooltip: l10n.previousDay,
            icon: const Icon(Icons.chevron_left),
            onPressed: day.showPreviousDay,
          ),
          Expanded(
            child: Text(
              _label(context),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            tooltip: l10n.nextDay,
            icon: const Icon(Icons.chevron_right),
            onPressed: day.isToday ? null : day.showNextDay,
          ),
        ],
      ),
    );
  }
}
