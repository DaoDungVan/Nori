import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/display_text.dart';
import '../../../../widgets/form_sheet.dart';
import '../../../../widgets/record_list.dart';
import '../../../nutrition/meal_labels.dart';
import '../../../nutrition/models/meal.dart';
import '../../../nutrition/widgets/meal_form.dart';
import '../../day_controller.dart';
import '../day_records.dart';
import 'section_card.dart';

/// The meals of the day by type. A type with nothing recorded says so and
/// offers to add it.
class MealCard extends StatelessWidget {
  const MealCard({required this.day, super.key});

  final DayController day;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SectionCard(
      title: l10n.mealsTitle,
      trailing: Text(l10n.kcalValue(formatNumber(day.eatenKcal))),
      children: [
        for (final type in MealType.values) ...[
          if (!day.meals.any((meal) => meal.mealType == type))
            _EmptySlot(day: day, type: type),
          for (final meal in day.meals.where((meal) => meal.mealType == type))
            RecordRow(
              key: ValueKey(meal.id),
              record: mealRecord(context, day, meal),
            ),
        ],
      ],
    );
  }
}

class _EmptySlot extends StatelessWidget {
  const _EmptySlot({required this.day, required this.type});

  final DayController day;
  final MealType type;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = l10n.mealOfType(mealTypeLabel(l10n, type).toLowerCase());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.surfaceContainerHighest,
                width: 2,
              ),
            ),
            child: Icon(
              Icons.restaurant,
              size: 20,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: theme.textTheme.titleSmall),
                Text(
                  l10n.notLogged,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            key: ValueKey('add-${type.name}'),
            style: TextButton.styleFrom(
              backgroundColor: theme.colorScheme.surface,
            ),
            onPressed: () =>
                showFormSheet(context, MealForm(day: day, initialType: type)),
            child: Text(l10n.add, semanticsLabel: '${l10n.add} $name'),
          ),
        ],
      ),
    );
  }
}
