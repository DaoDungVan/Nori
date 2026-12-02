import '../../l10n/app_localizations.dart';
import 'models/exercise.dart';

String muscleLabel(AppLocalizations l10n, MuscleGroup group) => switch (group) {
  MuscleGroup.chest => l10n.muscleChest,
  MuscleGroup.back => l10n.muscleBack,
  MuscleGroup.shoulders => l10n.muscleShoulders,
  MuscleGroup.arms => l10n.muscleArms,
  MuscleGroup.core => l10n.muscleCore,
  MuscleGroup.glutes => l10n.muscleGlutes,
  MuscleGroup.legs => l10n.muscleLegs,
};
