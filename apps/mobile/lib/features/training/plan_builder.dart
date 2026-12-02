import '../exercise/models/exercise.dart';
import 'catalog/exercise_catalog.dart';
import 'models/catalog_exercise.dart';
import 'models/training_prefs.dart';

enum Focus { lower, upper, core, full, cardio }

class Session {
  const Session(this.focus, this.exercises);

  final Focus focus;

  /// On a cardio day the first one is the main exercise.
  final List<CatalogExercise> exercises;
}

/// Monday is 1, as in [DateTime.weekday].
List<int> trainingWeekdays(int days) => switch (days) {
  <= 2 => const [1, 4],
  3 => const [1, 3, 5],
  4 => const [1, 2, 4, 6],
  _ => const [1, 2, 3, 5, 6],
};

const _groups = {
  Focus.lower: {MuscleGroup.legs, MuscleGroup.glutes},
  Focus.upper: {
    MuscleGroup.chest,
    MuscleGroup.back,
    MuscleGroup.shoulders,
    MuscleGroup.arms,
  },
  Focus.core: {MuscleGroup.core, MuscleGroup.back},
};

const _strength = {Activity.bodyweight, Activity.weights};

/// Order in which the liked activities take turns as the main exercise.
const _mains = [
  Activity.run,
  Activity.cycle,
  Activity.swim,
  Activity.walk,
  Activity.cardio,
  Activity.sport,
];

/// Whether this exercise may be suggested to this person.
bool suits(CatalogExercise exercise, TrainingPrefs prefs) =>
    exercise.places.any(prefs.places.contains) &&
    !exercise.strains.any(prefs.sore.contains) &&
    (!exercise.harder ||
        (!prefs.light && prefs.experience != Experience.starting));

/// What each training day of the week is for. With three days or more and
/// both liked, strength and cardio take turns.
List<Focus> weekFocuses(TrainingPrefs prefs) {
  final count = trainingWeekdays(prefs.days).length;
  final likes = prefs.likes;
  final strength = likes.isEmpty || likes.any(_strength.contains);
  final cardio = likes.isEmpty || likes.any(_mains.contains);
  const parts = [Focus.lower, Focus.upper, Focus.core];

  if (!strength) return List.filled(count, Focus.cardio);
  // Two days train everything.
  if (count <= 2) return List.filled(count, Focus.full);
  if (!cardio) return [for (var i = 0; i < count; i++) parts[i % 3]];
  return [
    for (var i = 0; i < count; i++) i.isEven ? parts[i ~/ 2] : Focus.cardio,
  ];
}

/// The session of a weekday, or null on a rest day and when a professional
/// should be asked first.
Session? sessionFor(TrainingPrefs prefs, int weekday) {
  final index = trainingWeekdays(prefs.days).indexOf(weekday);
  if (prefs.needsAdvice || index < 0) return null;

  final week = weekFocuses(prefs);
  final focus = week[index];
  final allowed = exerciseCatalog.where((one) => suits(one, prefs)).toList();
  // Which cardio day of the week this is, so that they differ.
  final turn = week.take(index).where((one) => one == focus).length;
  return Session(
    focus,
    focus == Focus.cardio
        ? _cardioDay(prefs, allowed, turn)
        : _strengthDay(prefs, allowed, focus, index),
  );
}

/// One exercise of each liked activity first, then their other forms.
List<CatalogExercise> _mainChoices(
  TrainingPrefs prefs,
  List<CatalogExercise> allowed,
) {
  bool main(CatalogExercise one) => _mains.contains(one.activity);
  var pool = allowed
      .where((one) => main(one) && prefs.likes.contains(one.activity))
      .toList();
  // Nothing liked, or nothing liked is possible here.
  if (pool.isEmpty) pool = allowed.where(main).toList();
  final byActivity = [
    for (final activity in _mains)
      pool.where((one) => one.activity == activity).toList(),
  ];
  return [
    for (var round = 0; round < pool.length; round++)
      for (final list in byActivity)
        if (round < list.length) list[round],
  ];
}

List<CatalogExercise> _cardioDay(
  TrainingPrefs prefs,
  List<CatalogExercise> allowed,
  int turn,
) {
  final mains = _mainChoices(prefs, allowed);
  final bodyweight =
      prefs.likes.isEmpty || prefs.likes.contains(Activity.bodyweight);
  CatalogExercise? first(MuscleGroup group) => allowed
      .where(
        (one) =>
            one.kind == ExerciseKind.bodyweight && one.groups.first == group,
      )
      .firstOrNull;

  return [
    if (mains.isNotEmpty) mains[turn % mains.length],
    // A little strength after it: a push-up and something for the middle.
    if (bodyweight) ...[?first(MuscleGroup.chest), ?first(MuscleGroup.core)],
  ];
}

List<CatalogExercise> _strengthDay(
  TrainingPrefs prefs,
  List<CatalogExercise> allowed,
  Focus focus,
  int index,
) {
  List<CatalogExercise> of(ExerciseKind kind) =>
      allowed.where((one) => one.kind == kind).toList();
  var own = of(ExerciseKind.bodyweight);
  var gym = of(ExerciseKind.gym);
  final likes = prefs.likes;
  // Only one of the two liked: the other is not mixed in.
  if (likes.contains(Activity.weights) &&
      !likes.contains(Activity.bodyweight)) {
    own = gym.isEmpty ? own : const [];
  }
  if (likes.contains(Activity.bodyweight) &&
      !likes.contains(Activity.weights)) {
    gym = const [];
  }
  // Take turns, so that a gym session still has push-ups.
  final pool = [
    for (var i = 0; i < own.length || i < gym.length; i++) ...[
      if (i < own.length) own[i],
      if (i < gym.length) gym[i],
    ],
  ];
  // Weights alone leave no exercise for some parts.
  final spare = of(ExerciseKind.bodyweight);

  final picked = <CatalogExercise>[];
  void pick(Focus part, int count) {
    var left = count;
    void from(List<CatalogExercise> list) {
      for (final one in list) {
        if (left == 0) return;
        if (!_groups[part]!.contains(one.groups.first) ||
            picked.any((other) => other.family == one.family)) {
          continue;
        }
        picked.add(one);
        left--;
      }
    }

    from(pool);
    if (left == count) from(spare);
  }

  if (focus == Focus.full) {
    pick(Focus.lower, 2);
    pick(Focus.upper, 2);
    pick(Focus.core, 1);
  } else {
    pick(focus, 4);
  }

  final mains = _mainChoices(prefs, allowed);
  if (mains.isNotEmpty) picked.add(mains[index % mains.length]);
  return picked;
}
