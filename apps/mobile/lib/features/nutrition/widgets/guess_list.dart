import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/display_text.dart';
import '../models/meal_guess.dart';

/// Hands the guesses to the form as one meal, within the limits of a meal in
/// packages/shared.
void applyGuesses(
  List<MealGuess> guesses,
  void Function(String name, int kcal) onGuess,
) {
  if (guesses.isEmpty) return;
  final name = guesses.map((guess) => guess.name).join(', ');
  final total = guesses.fold(0, (sum, item) => sum + item.caloriesKcal);
  onGuess(name.substring(0, min(name.length, 120)), min(total, 10000));
}

/// What the model answered, item by item, for the person to check.
class GuessList extends StatelessWidget {
  const GuessList({required this.guesses, required this.nothing, super.key});

  final List<MealGuess> guesses;

  /// Said when nothing was recognised.
  final String nothing;

  @override
  Widget build(BuildContext context) {
    if (guesses.isEmpty) return Text(nothing);
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        for (final guess in guesses)
          Text(l10n.aiMealItem(guess.name, formatNumber(guess.caloriesKcal))),
        Text(l10n.aiMealCheck, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
