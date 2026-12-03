import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../../widgets/number_field.dart';
import '../../home/day_controller.dart';
import '../meal_labels.dart';
import '../models/meal.dart';
import '../photo_picker.dart';
import 'meal_estimate_field.dart';
import 'meal_photo_field.dart';

class MealForm extends StatefulWidget {
  const MealForm({
    required this.day,
    this.meal,
    this.initialType,
    this.picker = const PhotoPicker(),
    super.key,
  });

  final DayController day;

  /// The meal being changed. Null adds a new one.
  final Meal? meal;

  /// Preselected for a new meal; null picks by the time of day.
  final MealType? initialType;
  final PhotoPicker picker;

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

  /// A new picture to send, or the saved one to drop.
  Uint8List? _photo;
  bool _photoRemoved = false;

  void _fill(String name, int kcal) {
    _name.text = name;
    _calories.text = '$kcal';
  }

  @override
  void dispose() {
    _name.dispose();
    _calories.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final photo = _photo;
    final removed = _photoRemoved;
    final old = widget.meal;
    final meal = Meal(
      id: old?.id ?? '',
      mealType: _type,
      name: _name.text.trim(),
      caloriesKcal: int.parse(_calories.text),
      eatenAt: old?.eatenAt ?? widget.day.timeForNewRecord(),
      note: old?.note,
    );
    final day = widget.day;
    final String? id;
    if (old == null) {
      id = await day.addMeal(meal);
    } else {
      await day.updateMeal(meal);
      id = old.id;
    }
    if (id == null || (photo == null && !removed)) return;
    try {
      if (photo != null) {
        await day.photos.save(id, photo);
      } else if (old?.hasPhoto ?? false) {
        await day.photos.delete(id);
      }
      await day.load();
    } on ApiException {
      // The meal is saved; saving the form again would record it twice.
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoNotSaved)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FormSheet(
      title: widget.meal == null ? l10n.newMealTitle : l10n.editMealTitle,
      onSubmit: _save,
      children: [
        MealPhotoField(
          client: widget.day.client,
          photos: widget.day.photos,
          picker: widget.picker,
          savedFor: (widget.meal?.hasPhoto ?? false) ? widget.meal!.id : null,
          onChanged: (bytes) {
            _photo = bytes;
            _photoRemoved = bytes == null;
          },
          onGuess: _fill,
        ),
        MealEstimateField(client: widget.day.client, onGuess: _fill),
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
