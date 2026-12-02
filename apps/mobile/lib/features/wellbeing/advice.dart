import 'models/mood.dart';
import 'models/sleep.dart';

/// Adults are advised to sleep at least this long every night (American
/// Academy of Sleep Medicine and Sleep Research Society, 2015).
const advisedSleep = Duration(hours: 7);

const _tiredBelow = Duration(hours: 6);

/// A mood of this level or lower is not a good day.
const _low = 2;

/// Days of a week with a low mood before talking to someone is mentioned.
const lowDaysToMention = 3;

/// Short or poor enough to suggest easier training.
bool isTired(Sleep? sleep) =>
    sleep != null && (sleep.length < _tiredBelow || sleep.quality <= _low);

/// What was recorded for one day; null where nothing was.
class DayCheck {
  const DayCheck({required this.date, this.mood, this.slept});

  final DateTime date;
  final int? mood;
  final Duration? slept;

  bool get isEmpty => mood == null && slept == null;
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// The latest mood and night of a day. Records are oldest first.
Mood? moodOn(DateTime day, List<Mood> moods) =>
    moods.where((mood) => _sameDay(mood.loggedAt.toLocal(), day)).lastOrNull;

Sleep? sleepOn(DateTime day, List<Sleep> sleeps) =>
    sleeps.where((sleep) => _sameDay(sleep.wokeAt.toLocal(), day)).lastOrNull;

/// The seven days that end with [shown], oldest first.
List<DayCheck> weekChecks(
  DateTime shown,
  List<Mood> moods,
  List<Sleep> sleeps,
) => [
  for (var back = 6; back >= 0; back--)
    if (DateTime(shown.year, shown.month, shown.day - back) case final day)
      DayCheck(
        date: day,
        mood: moodOn(day, moods)?.level,
        slept: sleepOn(day, sleeps)?.length,
      ),
];

int lowDays(List<DayCheck> week) => week.where((day) {
  final mood = day.mood;
  return mood != null && mood <= _low;
}).length;

/// Average mood after long enough nights and after short ones. Null until
/// there are two days of each to compare.
({double enough, double short})? moodBySleep(List<DayCheck> week) {
  final enough = <int>[];
  final short = <int>[];
  for (final day in week) {
    if ((day.mood, day.slept) case (final int mood, final Duration slept)) {
      (slept < advisedSleep ? short : enough).add(mood);
    }
  }
  if (enough.length < 2 || short.length < 2) return null;
  double average(List<int> all) => all.reduce((a, b) => a + b) / all.length;
  return (enough: average(enough), short: average(short));
}
