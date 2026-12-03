import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/features/wellbeing/advice.dart';
import 'package:nori/features/wellbeing/models/sleep.dart';
import 'package:nori/features/wellbeing/widgets/week_checks.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../home/fake_server.dart';

Sleep _night(Duration length, {int quality = 4}) {
  final woke = DateTime(2026, 12, 3, 7);
  return Sleep(
    id: 'a',
    bedAt: woke.subtract(length),
    wokeAt: woke,
    quality: quality,
  );
}

DayCheck _day(int mood, int hours) => DayCheck(
  date: DateTime(2026, 12, 3),
  mood: mood,
  slept: Duration(hours: hours),
);

/// A night that ended and a mood given [back] days ago.
void _record(FakeServer server, int back, {int hours = 5, int mood = 2}) {
  final now = DateTime.now();
  final woke = DateTime(now.year, now.month, now.day - back, 0, 1);
  server.sleeps.insert(0, {
    'id': 's$back',
    'bedAt': woke.subtract(Duration(hours: hours)).toUtc().toIso8601String(),
    'wokeAt': woke.toUtc().toIso8601String(),
    'quality': 4,
  });
  server.moods.insert(0, {
    'id': 'm$back',
    'mood': mood,
    'loggedAt': woke.toUtc().toIso8601String(),
    'note': null,
  });
}

Future<void> _open(
  WidgetTester tester,
  FakeServer server, {
  double textScale = 1,
}) async {
  SharedPreferences.setMockInitialValues({});
  tester.platformDispatcher
    ..accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    )
    ..textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  tester.view.physicalSize = const Size(360, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      home: HomePage(
        name: 'An',
        userId: 'user-1',
        api: ApiClient(token: 'token-1', client: server.client),
        onSignOut: () {},
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('calls a short or poor night tiring', () {
    expect(isTired(null), false);
    expect(isTired(_night(const Duration(hours: 6, minutes: 30))), false);
    expect(isTired(_night(const Duration(hours: 5, minutes: 59))), true);
    expect(isTired(_night(const Duration(hours: 8), quality: 2)), true);
  });

  test('compares moods only with two days of each kind', () {
    expect(moodBySleep([_day(4, 8), _day(4, 8), _day(2, 5)]), isNull);

    final compared = moodBySleep([
      _day(4, 8),
      _day(5, 7),
      _day(2, 5),
      _day(3, 6),
    ])!;
    expect(compared.enough, 4.5);
    expect(compared.short, 2.5);
  });

  testWidgets('answers a short night and several low days', (tester) async {
    final server = FakeServer();
    for (var back = 0; back < 3; back++) {
      _record(server, back);
    }
    await _open(tester, server);

    expect(find.textContaining('tối nay thử đi ngủ trước'), findsOneWidget);
    expect(find.textContaining('tab Tập sẽ gợi ý'), findsOneWidget);
    expect(find.textContaining('người bạn tin cậy'), findsOneWidget);
    expect(find.byType(WeekChecks), findsOneWidget);
  });

  testWidgets('says little after one good night', (tester) async {
    final server = FakeServer();
    _record(server, 0, hours: 8, mood: 4);
    await _open(tester, server);

    expect(find.textContaining('ngủ đủ 7 giờ'), findsOneWidget);
    expect(find.textContaining('người bạn tin cậy'), findsNothing);
    expect(find.byType(WeekChecks), findsNothing);
  });

  testWidgets('the week fits large text on a narrow screen', (tester) async {
    final server = FakeServer();
    for (var back = 0; back < 7; back++) {
      _record(server, back, hours: back.isEven ? 8 : 5, mood: 1 + back % 5);
    }
    await _open(tester, server, textScale: 2);
    await tester.ensureVisible(find.byType(WeekChecks));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
