import '../../exercise/models/exercise.dart';
import '../models/catalog_exercise.dart';

/// Weights and machines.
const gymExercises = <CatalogExercise>[
  CatalogExercise(
    30,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.chest, MuscleGroup.arms, MuscleGroup.shoulders],
    5.0,
    strains: {SoreArea.shoulder, SoreArea.wrist},
    reps: 10,
  ),
  CatalogExercise(
    31,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.back, MuscleGroup.arms],
    3.5,
    strains: {SoreArea.shoulder},
    reps: 10,
  ),
  CatalogExercise(
    32,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.back, MuscleGroup.arms],
    3.5,
    reps: 10,
  ),
  CatalogExercise(
    33,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.legs, MuscleGroup.glutes],
    5.0,
    strains: {SoreArea.knee},
    reps: 10,
  ),
  CatalogExercise(
    34,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.back, MuscleGroup.glutes, MuscleGroup.legs],
    6.0,
    strains: {SoreArea.back},
    harder: true,
    reps: 8,
  ),
  CatalogExercise(
    35,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.shoulders, MuscleGroup.arms],
    3.5,
    strains: {SoreArea.shoulder},
    reps: 10,
  ),
  CatalogExercise(
    36,
    ExerciseKind.gym,
    {Place.gym},
    [MuscleGroup.arms],
    3.5,
    strains: {SoreArea.wrist},
    reps: 12,
  ),
];
