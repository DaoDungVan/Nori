import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
        userId: 'user-1',
        api: ApiClient(token: 'token-1', client: server.client),
        onSignOut: () {},
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Tập').last);
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _answer(WidgetTester tester, {required String safety}) async {
  await _tap(tester, find.text('Tạo lịch tập'));
  for (final choice in ['Thỉnh thoảng', '3 ngày']) {
    await _tap(tester, find.widgetWithText(ChoiceChip, choice));
  }
  await _tap(tester, find.widgetWithText(FilterChip, 'Ở nhà'));
  await _tap(tester, find.widgetWithText(ChoiceChip, safety));
  await _tap(tester, find.text('Lưu'));
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('plans from the library, trains and saves the workout', (
    tester,
  ) async {
    final server = FakeServer();
    await _open(tester, server);

    await _tap(tester, find.textContaining('Xem tất cả'));
    await _tap(tester, find.byTooltip('Thêm vào yêu thích').first);
    // The filters may have scrolled just out of view.
    await _tap(
      tester,
      find.widgetWithText(ChoiceChip, 'Yêu thích', skipOffstage: false),
    );
    expect(find.text('Đi bộ nhanh'), findsOneWidget);

    await _tap(tester, find.text('Đi bộ nhanh'));
    await _tap(tester, find.text('Thêm vào kế hoạch hôm nay'));
    // The message about the first add covers the button until it leaves.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Thêm vào kế hoạch hôm nay'));
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.byType(BackButton));
    expect(find.text('30 phút'), findsOneWidget, reason: 'added twice');

    await _tap(tester, find.text('Bắt đầu tập'));
    await _tap(tester, find.text('Kết thúc buổi tập'));
    expect(server.exercises, isEmpty, reason: 'nothing ticked yet');

    await _tap(tester, find.byKey(const ValueKey('set-1-1')));
    await _tap(tester, find.text('Kết thúc buổi tập'));
    expect(find.byType(TextFormField), findsNothing, reason: 'nothing to type');
    expect(find.textContaining('Đã lưu buổi tập 1 phút'), findsOneWidget);

    final saved = server.exercises.single;
    expect(saved['activity'], 'Đi bộ nhanh');
    // Taken from the clock, which has barely run here.
    expect(saved['durationMinutes'], 1);
    // (4.3 - 1) x 65 kg x one minute.
    expect(saved['caloriesBurnedKcal'], 4);
    expect(saved['muscleGroups'], ['legs']);
    expect(find.text('Bắt đầu tập'), findsNothing, reason: 'plan cleared');
  });

  testWidgets('trains lighter after a short night', (tester) async {
    final now = DateTime.now();
    final woke = DateTime(now.year, now.month, now.day, 5);
    final server = FakeServer()
      ..sleeps.add({
        'id': 's1',
        'bedAt': woke.subtract(const Duration(hours: 4)).toIso8601String(),
        'wokeAt': woke.toIso8601String(),
        'quality': 1,
      });
    await _open(tester, server);
    const note = 'Đêm qua bạn ngủ ít hoặc không ngon, hôm nay nên tập nhẹ hơn.';
    expect(find.text(note), findsOneWidget);

    await _tap(tester, find.textContaining('Xem tất cả'));
    await _tap(tester, find.text('Đi bộ nhanh'));
    expect(find.text(note), findsOneWidget);
    await _tap(tester, find.text('Thêm vào kế hoạch hôm nay'));
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.byType(BackButton));

    expect(find.text('10 phút'), findsOneWidget, reason: '15 when rested');
    expect(find.text('Chuyển sang bản nhẹ'), findsNothing);
  });

  testWidgets('stops the clock once everything is ticked', (tester) async {
    await _open(tester, FakeServer());
    await _tap(tester, find.textContaining('Xem tất cả'));
    await _tap(tester, find.text('Đi bộ nhanh'));
    await _tap(tester, find.text('Thêm vào kế hoạch hôm nay'));
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.text('Bắt đầu tập'));
    await _tap(tester, find.byKey(const ValueKey('set-1-1')));

    String clock() =>
        tester.widget<Text>(find.textContaining('Đang tập ·')).data!;
    final before = clock();
    // The elapsed time comes from the real clock, so really wait.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1200)),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(clock(), before);
  });

  testWidgets('builds no schedule when advice is needed', (tester) async {
    await _open(tester, FakeServer());
    await _answer(tester, safety: 'Có');

    expect(find.textContaining('Nori không tự lên lịch'), findsOneWidget);
    expect(find.text('Đưa vào kế hoạch hôm nay'), findsNothing);
  });

  testWidgets('keeps the schedule of an account after reopening', (
    tester,
  ) async {
    await _open(tester, FakeServer());
    await _answer(tester, safety: 'Không');
    expect(find.text('Tạo lịch tập'), findsNothing);
    expect(
      find.text('Đưa vào kế hoạch hôm nay'),
      findsOneWidget,
      reason: 'there is a suggestion on a rest day too',
    );

    await tester.pumpWidget(const SizedBox());
    await _open(tester, FakeServer());
    expect(find.text('Đổi câu trả lời'), findsOneWidget);
  });

  testWidgets('fits large text on a narrow screen', (tester) async {
    await _open(tester, FakeServer(), textScale: 2);
    await _answer(tester, safety: 'Không');
    await _tap(tester, find.textContaining('Xem tất cả'));
    await _tap(tester, find.text('Đi bộ nhanh'));
    await _tap(tester, find.text('Thêm vào kế hoạch hôm nay'));
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.text('Bắt đầu tập'));

    expect(tester.takeException(), isNull);
  });
}
