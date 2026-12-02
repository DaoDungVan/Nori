import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/wellbeing/models/mood.dart';
import 'package:nori/features/wellbeing/models/sleep.dart';

void main() {
  test('reads and writes a mood as the API does', () {
    final mood = Mood.fromJson(const {
      'id': 'm1',
      'mood': 4,
      'loggedAt': '2026-12-02T01:30:00.000Z',
      'note': null,
    });

    expect(mood.level, 4);
    expect(mood.toInput(), {
      'mood': 4,
      'loggedAt': '2026-12-02T01:30:00.000Z',
      'note': null,
    });
  });

  test('reads and writes a night as the API does', () {
    const input = {
      'bedAt': '2026-12-01T16:00:00.000Z',
      'wokeAt': '2026-12-01T23:30:00.000Z',
      'quality': 2,
    };
    final sleep = Sleep.fromJson(const {'id': 's1', ...input});

    expect(sleep.length, const Duration(hours: 7, minutes: 30));
    expect(sleep.toInput(), input);
  });
}
