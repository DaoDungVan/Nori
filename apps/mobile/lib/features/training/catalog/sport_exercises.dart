import '../../exercise/models/exercise.dart';
import '../models/catalog_exercise.dart';

/// Games and yoga, counted in minutes.
const sportExercises = <CatalogExercise>[
  CatalogExercise(
    50,
    ExerciseKind.sport,
    {Place.outdoor},
    [MuscleGroup.legs, MuscleGroup.shoulders, MuscleGroup.arms],
    5.5,
    strains: {SoreArea.knee, SoreArea.shoulder},
  ),
  CatalogExercise(
    51,
    ExerciseKind.sport,
    {Place.outdoor},
    [MuscleGroup.legs, MuscleGroup.glutes],
    7.0,
    strains: {SoreArea.knee},
  ),
  CatalogExercise(
    52,
    ExerciseKind.sport,
    {Place.outdoor, Place.gym},
    [MuscleGroup.legs, MuscleGroup.arms],
    6.5,
    strains: {SoreArea.knee},
  ),
  CatalogExercise(
    53,
    ExerciseKind.sport,
    {Place.home, Place.gym},
    [MuscleGroup.core, MuscleGroup.back],
    2.5,
  ),
];
