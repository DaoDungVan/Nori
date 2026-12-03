import 'body_profile.dart';

/// What fills a usual day, mapped roughly to the levels the formula knows.
enum DailyJob {
  student(ActivityLevel.mostlySitting),
  office(ActivityLevel.mostlySitting),
  driver(ActivityLevel.mostlySitting),
  sales(ActivityLevel.onFeet),
  teacher(ActivityLevel.onFeet),
  homemaker(ActivityLevel.onFeet),
  builder(ActivityLevel.physicalWork),
  farmer(ActivityLevel.physicalWork),

  /// The user picks the level.
  other(null);

  const DailyJob(this.level);

  final ActivityLevel? level;
}
