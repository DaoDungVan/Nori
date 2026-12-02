import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/training/catalog/exercise_catalog.dart';
import 'package:nori/features/training/models/catalog_exercise.dart';
import 'package:nori/features/training/models/training_prefs.dart';
import 'package:nori/features/training/plan_builder.dart';
import 'package:nori/features/training/session_math.dart';
import 'package:nori/features/training/training_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

TrainingPrefs _prefs({
  Experience experience = Experience.sometimes,
  int days = 3,
  Set<Place> places = const {Place.home},
  Set<Activity> likes = const {},
  Set<SoreArea> sore = const {},
  bool needsAdvice = false,
}) => TrainingPrefs(
  experience: experience,
  days: days,
  places: places,
  likes: likes,
  sore: sore,
  needsAdvice: needsAdvice,
);

void main() {
  test('every combination gives a session that suits the person', () {
    for (final experience in Experience.values) {
      for (final place in Place.values) {
        for (final sore in [<SoreArea>{}, SoreArea.values.toSet()]) {
          for (var days = 2; days <= 5; days++) {
            final prefs = _prefs(
              experience: experience,
              days: days,
              places: {place},
              sore: sore,
            );
            for (final weekday in trainingWeekdays(days)) {
              final session = sessionFor(prefs, weekday)!;
              expect(
                session.exercises,
                isNotEmpty,
                reason: '${prefs.toJson()}',
              );
              expect(session.exercises.every((one) => suits(one, prefs)), true);
              expect(
                session.exercises.toSet(),
                hasLength(session.exercises.length),
              );
            }
          }
        }
      }
    }
  });

  test('leaves out what loads a sore knee and what is too hard', () {
    final session = sessionFor(
      _prefs(experience: Experience.starting, sore: {SoreArea.knee}),
      1,
    )!;

    expect(
      session.exercises.where((one) => one.strains.contains(SoreArea.knee)),
      isEmpty,
    );
    expect(session.exercises.where((one) => one.harder), isEmpty);
  });

  test('has no session on a rest day or when advice is needed', () {
    expect(sessionFor(_prefs(), 2), isNull);
    expect(sessionFor(_prefs(needsAdvice: true), 1), isNull);
  });

  test('estimates calories above resting, weighed by length', () {
    final walk = exerciseById(1)!;
    final run = exerciseById(2)!;

    // (8.3 - 1) x 60 kg x half an hour.
    expect(estimateKcal([(run, 30)], weightKg: 60, minutes: 30), 219);
    // Equal parts of 4.3 and 8.3 average 6.3.
    expect(
      estimateKcal([(walk, 10), (run, 10)], weightKg: 60, minutes: 60),
      318,
    );
    expect(estimateKcal(const [], weightKg: 60, minutes: 30), 0);
  });

  test('keeps the answers through storage', () {
    final prefs = _prefs(sore: {SoreArea.back}, days: 4);

    expect(TrainingPrefs.fromJson(prefs.toJson()).toJson(), prefs.toJson());
  });

  test('takes turns between strength and cardio', () {
    expect(weekFocuses(_prefs()), [Focus.lower, Focus.cardio, Focus.upper]);
    expect(weekFocuses(_prefs(likes: {Activity.run})), [
      Focus.cardio,
      Focus.cardio,
      Focus.cardio,
    ]);
    expect(weekFocuses(_prefs(likes: {Activity.weights})), [
      Focus.lower,
      Focus.upper,
      Focus.core,
    ]);
  });

  test('suggests running, cycling and push-ups where they are possible', () {
    final prefs = _prefs(
      places: {Place.gym, Place.outdoor},
      likes: {Activity.run, Activity.cycle, Activity.bodyweight},
      days: 5,
    );
    final mains = [
      for (final weekday in trainingWeekdays(5))
        if (sessionFor(prefs, weekday)! case final session
            when session.focus == Focus.cardio)
          session.exercises.first.activity,
    ];
    expect(mains, [Activity.run, Activity.cycle]);

    // The upper day of a week with weights too.
    final gym = sessionFor(_prefs(places: {Place.gym}), 5)!;
    expect(gym.exercises.map((one) => one.id), contains(10));
    expect(
      gym.exercises.where((one) => one.family == 10),
      hasLength(1),
      reason: 'one form of push-up is enough',
    );
    final starting = sessionFor(
      _prefs(experience: Experience.starting, places: {Place.gym}),
      5,
    )!;
    expect(starting.exercises.map((one) => one.id), contains(11));
  });

  test('makes an easier session for a tired day', () {
    final prefs = _prefs(experience: Experience.regular);
    final light = prefs.eased();

    expect(light.sets, lessThan(prefs.sets));
    expect(light.cardioMinutes, lessThan(prefs.cardioMinutes));
    expect(sessionFor(light, 1)!.exercises.where((one) => one.harder), isEmpty);
  });

  test('reads answers saved with one place', () {
    final prefs = TrainingPrefs.fromJson({
      'experience': 'sometimes',
      'days': 3,
      'place': 'gym',
      'needsAdvice': false,
      'sore': <Object?>[],
    });

    expect(prefs.places, {Place.gym});
    expect(prefs.likes, isEmpty);
  });

  test('does not carry a plan into the next day', () async {
    SharedPreferences.setMockInitialValues({});
    var now = DateTime(2026, 12, 3, 23);
    final training = TrainingController('user-1', now: () => now);
    await training.usePlan([10, 12], light: true);
    expect(training.plan.keys, [10, 12]);
    expect(training.light, true);

    final reopened = TrainingController('user-1', now: () => now);
    await reopened.load();
    expect(reopened.plan.keys, [10, 12]);

    now = DateTime(2026, 12, 4, 6);
    expect(reopened.plan, isEmpty);
    expect(reopened.light, false);
  });

  test('has unique ids', () {
    expect({
      for (final one in exerciseCatalog) one.id,
    }, hasLength(exerciseCatalog.length));
  });
}
