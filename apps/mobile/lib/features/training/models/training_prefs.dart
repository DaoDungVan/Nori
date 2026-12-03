import 'catalog_exercise.dart';

enum Experience { starting, sometimes, regular }

/// What the schedule is built from. Kept on the device only.
class TrainingPrefs {
  const TrainingPrefs({
    required this.experience,
    required this.days,
    required this.places,
    required this.needsAdvice,
    this.likes = const {},
    this.sore = const {},
    this.light = false,
  });

  factory TrainingPrefs.fromJson(Map<String, Object?> json) => TrainingPrefs(
    experience: Experience.values.byName(json['experience']! as String),
    days: json['days']! as int,
    // Answers saved before several places could be picked hold one.
    places: {
      for (final name
          in json['places'] as List<Object?>? ?? [json['place']! as String])
        Place.values.byName(name! as String),
    },
    likes: {
      for (final name in json['likes'] as List<Object?>? ?? const [])
        Activity.values.byName(name! as String),
    },
    needsAdvice: json['needsAdvice']! as bool,
    sore: {
      for (final name in json['sore']! as List<Object?>)
        SoreArea.values.byName(name! as String),
    },
  );

  /// Used where nothing has been answered yet.
  static const beginner = TrainingPrefs(
    experience: Experience.starting,
    days: 2,
    places: {},
    needsAdvice: false,
  );

  final Experience experience;

  /// Training days a week, from 2 to 5.
  final int days;
  final Set<Place> places;

  /// Empty means anything.
  final Set<Activity> likes;
  final Set<SoreArea> sore;

  /// A professional should be asked before any schedule. The conditions
  /// behind the answer are not stored.
  final bool needsAdvice;

  /// An easier version for a tired day. Not saved with the answers.
  final bool light;

  /// Sets of a strength exercise.
  int get sets => (experience == Experience.starting ? 2 : 3) - (light ? 1 : 0);

  /// Minutes of a cardio exercise.
  int get cardioMinutes => switch (experience) {
    Experience.starting => light ? 10 : 15,
    Experience.sometimes => light ? 15 : 20,
    Experience.regular => light ? 20 : 30,
  };

  TrainingPrefs eased() => TrainingPrefs(
    experience: experience,
    days: days,
    places: places,
    likes: likes,
    sore: sore,
    needsAdvice: needsAdvice,
    light: true,
  );

  Map<String, Object?> toJson() => {
    'experience': experience.name,
    'days': days,
    'places': [for (final place in places) place.name],
    'likes': [for (final one in likes) one.name],
    'needsAdvice': needsAdvice,
    'sore': [for (final area in sore) area.name],
  };
}
