import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../../widgets/number_field.dart';
import '../../home/day_controller.dart';
import '../meal_labels.dart';
import '../models/meal.dart';
import 'meal_estimate_field.dart';

class MealForm extends StatefulWidget {
  const MealForm({required this.day, this.meal, this.initialType, super.key});

  final DayController day;

  /// The meal being changed. Null adds a new one.
  final Meal? meal;

  /// Preselected for a new meal; null picks by the time of day.
  final MealType? initialType;

  @override
  State<MealForm> createState() => _MealFormState();
}

class _MealFormState extends State<MealForm> {
  late final _name = TextEditingController(text: widget.meal?.name);
  late final _calories = TextEditingController(
    text: widget.meal?.caloriesKcal.toString(),
  );
  late MealType _type =
      widget.meal?.mealType ??
      widget.initialType ??
      mealTypeAt(DateTime.now().hour);

  @override
  void dispose() {
    _name.dispose();
    _calories.dispose();
    super.dispose();
  }

  Future<void> _save() {
    final old = widget.meal;
    final meal = Meal(
      id: old?.id ?? '',
      mealType: _type,
      name: _name.text.trim(),
      caloriesKcal: int.parse(_calories.text),
      eatenAt: old?.eatenAt ?? widget.day.timeForNewRecord(),
      note: old?.note,
    );
    return old == null ? widget.day.addMeal(meal) : widget.day.updateMeal(meal);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FormSheet(
      title: widget.meal == null ? l10n.newMealTitle : l10n.editMealTitle,
      onSubmit: _save,
      children: [
        if (widget.meal == null)
          MealEstimateField(
            client: widget.day.client,
            onGuess: (name, kcal) {
              _name.text = name;
              _calories.text = '$kcal';
            },
          ),
        TextFormField(
          controller: _name,
          decoration: InputDecoration(
            labelText: l10n.mealNameLabel,
            counterText: '',
          ),
          maxLength: 120,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          validator: (value) =>
              (value ?? '').trim().isEmpty ? l10n.fieldRequired : null,
        ),
        NumberField(
          controller: _calories,
          label: l10n.mealCaloriesLabel,
          min: 0,
          max: 10000,
        ),
        Wrap(
          spacing: 8,
          children: [
            for (final type in MealType.values)
              ChoiceChip(
                label: Text(mealTypeLabel(l10n, type)),
                selected: _type == type,
                onSelected: (_) => setState(() => _type = type),
              ),
          ],
        ),
      ],
    );
  }
}
