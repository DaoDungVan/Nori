import '../models/catalog_exercise.dart';
import 'bodyweight_exercises.dart';
import 'cardio_exercises.dart';
import 'gym_exercises.dart';
import 'sport_exercises.dart';

/// Sample catalogue built into the app. The MET values are rough, after the
/// Compendium of Physical Activities (Ainsworth et al., 2011).
const exerciseCatalog = <CatalogExercise>[
  ...cardioExercises,
  ...bodyweightExercises,
  ...gymExercises,
  ...sportExercises,
];

CatalogExercise? exerciseById(int id) =>
    exerciseCatalog.where((exercise) => exercise.id == id).firstOrNull;
