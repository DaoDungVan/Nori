import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/features/wellbeing/models/sleep.dart';
import 'package:nori/features/wellbeing/widgets/wellbeing_card.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';

import '../home/fake_server.dart';

Future<void> _open(
  WidgetTester tester,
  FakeServer server, {
  double textScale = 1,
}) async {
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
        api: ApiClient(token: 'token-1', client: server.client),
        onSignOut: () {},
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('one tap records the mood, another changes it', (tester) async {
    final server = FakeServer();
    await _open(tester, server);

    await _tap(tester, find.byKey(const ValueKey('mood-4')));
    expect(server.moods.single['mood'], 4);
    expect(find.text('Vui'), findsOneWidget);

    await _tap(tester, find.byKey(const ValueKey('mood-2')));
    expect(server.moods.single['mood'], 2);
    expect(find.text('Không vui'), findsOneWidget);

    await _tap(tester, find.text('Xóa tâm trạng'));
    expect(server.moods, hasLength(1), reason: 'asks first');
    await _tap(tester, find.widgetWithText(FilledButton, 'Xóa'));
    expect(server.moods, isEmpty);
  });

  testWidgets('records a night that started the evening before', (
    tester,
  ) async {
    final server = FakeServer();
    await _open(tester, server);

    await _tap(tester, find.text('Ghi giấc ngủ'));
    await _tap(tester, find.widgetWithText(ChoiceChip, 'Ngon'));
    await _tap(tester, find.text('Lưu'));

    final night = Sleep.fromJson(server.sleeps.single);
    expect(night.length, const Duration(hours: 8));
    expect(night.wokeAt.day, DateTime.now().day);
    expect(night.quality, 4);
    expect(find.text('8 giờ · Ngon'), findsOneWidget);
    expect(find.text('Giấc ngủ: 23:00 – 07:00'), findsOneWidget);
  });

  testWidgets('repeats the last night with one tap', (tester) async {
    final now = DateTime.now();
    DateTime at(int daysAgo, int hour) =>
        DateTime(now.year, now.month, now.day - daysAgo, hour);
    final server = FakeServer()
      ..sleeps.add({
        'id': 's1',
        'bedAt': at(2, 23).toUtc().toIso8601String(),
        'wokeAt': at(1, 6).toUtc().toIso8601String(),
        'quality': 3,
      });
    await _open(tester, server);

    expect(find.textContaining('23:00 – 06:00'), findsOneWidget);
    await _tap(tester, find.byKey(const ValueKey('repeat-4')));

    final saved = Sleep.fromJson(server.sleeps.last);
    expect(saved.bedAt, at(1, 23));
    expect(saved.wokeAt, at(0, 6));
    expect(saved.quality, 4);
  });

  testWidgets('a failure stays in its card and can be retried', (tester) async {
    final server = FakeServer()..failing.add('moods');
    await _open(tester, server);
    final retry = find.descendant(
      of: find.byType(WellbeingCard),
      matching: find.text('Thử lại'),
    );
    expect(retry, findsOneWidget);
    expect(find.text('Thử lại'), findsOneWidget, reason: 'the rest works');

    server.failing.clear();
    await _tap(tester, retry);
    expect(find.byKey(const ValueKey('mood-3')), findsOneWidget);

    server.failing.add('moods');
    await _tap(tester, find.byKey(const ValueKey('mood-3')));
    expect(find.byType(SnackBar), findsOneWidget);
    expect(server.moods, isEmpty);
  });

  testWidgets('fits large text on a narrow screen', (tester) async {
    final server = FakeServer();
    await _open(tester, server, textScale: 2);
    await _tap(tester, find.byKey(const ValueKey('mood-3')));
    await _tap(tester, find.text('Ghi giấc ngủ'));

    expect(tester.takeException(), isNull);
  });
}
