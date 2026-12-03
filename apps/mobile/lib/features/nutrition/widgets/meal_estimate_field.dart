import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/display_text.dart';
import '../models/meal_guess.dart';
import '../nutrition_api.dart';

/// Turns a sentence into a name and calories for the user to check. Shows
/// nothing when the server does not offer it.
class MealEstimateField extends StatefulWidget {
  const MealEstimateField({
    required this.client,
    required this.onGuess,
    super.key,
  });

  final ApiClient client;
  final void Function(String name, int kcal) onGuess;

  @override
  State<MealEstimateField> createState() => _MealEstimateFieldState();
}

class _MealEstimateFieldState extends State<MealEstimateField> {
  final _text = TextEditingController();
  bool _offered = false;
  bool _busy = false;
  bool _failed = false;

  /// Null until asked.
  List<MealGuess>? _guesses;

  NutritionApi get _api => NutritionApi(widget.client);

  @override
  void initState() {
    super.initState();
    unawaited(_check());
  }

  Future<void> _check() async {
    try {
      final offered = await _api.canEstimate();
      if (mounted) setState(() => _offered = offered);
    } on ApiException {
      return;
    }
  }

  Future<void> _ask() async {
    final text = _text.text.trim();
    if (_busy || text.length < 3) return;
    setState(() {
      _busy = true;
      _failed = false;
      _guesses = null;
    });
    try {
      final guesses = await _api.estimate(text);
      if (!mounted) return;
      if (guesses.isNotEmpty) {
        final name = guesses.map((guess) => guess.name).join(', ');
        final total = guesses.fold(0, (sum, item) => sum + item.caloriesKcal);
        // The limits of a meal in packages/shared.
        widget.onGuess(
          name.substring(0, min(name.length, 120)),
          min(total, 10000),
        );
      }
      setState(() => _guesses = guesses);
    } on ApiException {
      if (mounted) setState(() => _failed = true);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_offered) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final guesses = _guesses;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        TextField(
          controller: _text,
          decoration: InputDecoration(
            labelText: l10n.aiMealLabel,
            hintText: l10n.aiMealHint,
            counterText: '',
          ),
          maxLength: 300,
          minLines: 1,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
        ),
        Text(l10n.aiMealPrivacy, style: theme.textTheme.bodySmall),
        OutlinedButton.icon(
          onPressed: _busy ? null : _ask,
          icon: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.auto_awesome),
          label: Text(l10n.aiMealButton),
        ),
        if (_failed)
          Text(
            l10n.aiMealFailed,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        if (guesses != null && guesses.isEmpty) Text(l10n.aiMealNothing),
        if (guesses != null && guesses.isNotEmpty) ...[
          for (final guess in guesses)
            Text(l10n.aiMealItem(guess.name, formatNumber(guess.caloriesKcal))),
          Text(l10n.aiMealCheck, style: theme.textTheme.bodySmall),
        ],
        const Divider(),
      ],
    );
  }
}
