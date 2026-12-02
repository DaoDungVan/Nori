import '../../l10n/app_localizations.dart';
import 'models/meal.dart';

String mealTypeLabel(AppLocalizations l10n, MealType type) => switch (type) {
  MealType.breakfast => l10n.mealBreakfast,
  MealType.lunch => l10n.mealLunch,
  MealType.dinner => l10n.mealDinner,
  MealType.snack => l10n.mealSnack,
};
