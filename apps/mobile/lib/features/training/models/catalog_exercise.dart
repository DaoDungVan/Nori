import '../../exercise/models/exercise.dart';

enum ExerciseKind { cardio, bodyweight, gym, sport }

enum Place { home, gym, outdoor }

/// What someone may say they like doing.
enum Activity { walk, run, cycle, swim, cardio, bodyweight, weights, sport }

/// Places an exercise loads, so that a sore one can be left out.
enum SoreArea { knee, back, shoulder, wrist }

class CatalogExercise {
  const CatalogExercise(
    this.id,
    this.kind,
    this.places,
    this.groups,
    this.met, {
    this.strains = const {},
    this.harder = false,
    this.reps = 0,
    this.seconds = false,
    this.likedAs,
    this.variantOf,
  });

  final int id;
  final ExerciseKind kind;
  final Set<Place> places;
  final List<MuscleGroup> groups;

  /// How hard it is, in multiples of resting.
  final double met;
  final Set<SoreArea> strains;

  /// Not suggested to someone who is only starting.
  final bool harder;

  /// Repetitions of a set, or seconds when [seconds]. Zero is timed in
  /// minutes instead.
  final int reps;
  final bool seconds;

  /// Set where [kind] is too broad to tell.
  final Activity? likedAs;

  /// The exercise this is another form of; one session takes only one.
  final int? variantOf;

  bool get inSets => reps > 0;

  int get family => variantOf ?? id;

  Activity get activity =>
      likedAs ??
      switch (kind) {
        ExerciseKind.cardio => Activity.cardio,
        ExerciseKind.bodyweight => Activity.bodyweight,
        ExerciseKind.gym => Activity.weights,
        ExerciseKind.sport => Activity.sport,
      };
}
