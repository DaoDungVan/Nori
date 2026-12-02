import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../../widgets/number_field.dart';
import '../../home/day_controller.dart';
import '../meal_labels.dart';
import '../models/meal.dart';

class MealForm extends StatefulWidget {
  const MealForm({required this.day, this.meal, super.key});

  final DayController day;

  /// The meal being changed. Null adds a new one.
  final Meal? meal;

  @override
  State<MealForm> createState() => _MealFormState();
}

class _MealFormState extends State<MealForm> {
  late final _name = TextEditingController(text: widget.meal?.name);
  late final _calories = TextEditingController(
    text: widget.meal?.caloriesKcal.toString(),
  );
  late MealType _type = widget.meal?.mealType ?? _typeAt(DateTime.now().hour);

  static MealType _typeAt(int hour) => switch (hour) {
    >= 4 && < 10 => MealType.breakfast,
    >= 10 && < 14 => MealType.lunch,
    >= 17 && < 21 => MealType.dinner,
    _ => MealType.snack,
  };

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
