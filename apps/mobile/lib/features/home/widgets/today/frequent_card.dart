import 'package:flutter/material.dart';

import '../../../../api/api_client.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/display_text.dart';
import '../../../nutrition/meal_history.dart';
import '../../../nutrition/meal_labels.dart';
import '../../../nutrition/models/meal.dart';
import '../../day_controller.dart';
import 'section_card.dart';

/// Meals eaten more than once, each added again with one tap.
class FrequentCard extends StatefulWidget {
  const FrequentCard({required this.day, required this.meals, super.key});

  final DayController day;
  final List<FrequentMeal> meals;

  @override
  State<FrequentCard> createState() => _FrequentCardState();
}

class _FrequentCardState extends State<FrequentCard> {
  /// One request at a time, so a double tap cannot record a meal twice.
  bool _busy = false;

  Future<void> _addAgain(Meal old) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    var message = l10n.addedMeal(old.name);
    try {
      await widget.day.addMeal(
        Meal(
          id: '',
          mealType: mealTypeAt(DateTime.now().hour),
          name: old.name,
          caloriesKcal: old.caloriesKcal,
          eatenAt: widget.day.timeForNewRecord(),
        ),
      );
    } on ApiException catch (exception) {
      message = apiErrorText(l10n, exception.error);
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SectionCard(
      title: l10n.frequentTitle,
      children: [
        for (final (:latest, :count) in widget.meals)
          ListTile(
            title: Text(latest.name),
            subtitle: Text(
              '${l10n.kcalValue(formatNumber(latest.caloriesKcal))} · '
              '${l10n.frequentCount(count)}',
            ),
            trailing: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.surface,
              ),
              onPressed: _busy ? null : () => _addAgain(latest),
              child: Text(
                l10n.add,
                semanticsLabel: '${l10n.add} ${latest.name}',
              ),
            ),
          ),
      ],
    );
  }
}
