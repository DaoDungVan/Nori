import '../../l10n/app_localizations.dart';
import 'models/meal.dart';

/// The type of a meal eaten at this hour, when the user does not say.
MealType mealTypeAt(int hour) => switch (hour) {
  >= 4 && < 10 => MealType.breakfast,
  >= 10 && < 14 => MealType.lunch,
  >= 17 && < 21 => MealType.dinner,
  _ => MealType.snack,
};

String mealTypeLabel(AppLocalizations l10n, MealType type) => switch (type) {
  MealType.breakfast => l10n.mealBreakfast,
  MealType.lunch => l10n.mealLunch,
  MealType.dinner => l10n.mealDinner,
  MealType.snack => l10n.mealSnack,
};
