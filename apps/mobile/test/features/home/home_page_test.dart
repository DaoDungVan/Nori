import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_server.dart';

var _signedOut = false;

Future<void> _open(
  WidgetTester tester,
  FakeServer server, {
  double textScale = 1,
}) async {
  // The mascot and the muscle glow loop forever unless motion is reduced.
  tester.platformDispatcher
    ..accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    )
    ..textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  _signedOut = false;

  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      home: HomePage(
        name: 'An',
        api: ApiClient(token: 'token-1', client: server.client),
        onSignOut: () => _signedOut = true,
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

Future<void> _fill(WidgetTester tester, String label, String value) =>
    tester.enterText(find.widgetWithText(TextFormField, label), value);

/// Opens the form for a new meal through the round add button.
Future<void> _addMeal(WidgetTester tester) async {
  await _tap(tester, find.byTooltip('Thêm'));
  await _tap(tester, find.widgetWithText(FilledButton, 'Bữa ăn'));
}

Map<String, Object?> _meal(String name, int kcal, DateTime eatenAt) => {
  'id': name,
  'mealType': 'lunch',
  'name': name,
  'caloriesKcal': kcal,
  'eatenAt': eatenAt.toUtc().toIso8601String(),
  'note': null,
};

Map<String, Object?> _lastBody(FakeServer server, String method) =>
    jsonDecode(server.requests.lastWhere((r) => r.method == method).body)
        as Map<String, Object?>;

void main() {
  // The training tab reads what is stored on the device.
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('shows an empty day with a way to start', (tester) async {
    final server = FakeServer();
    await _open(tester, server);

    expect(find.bySemanticsLabel('Đã ăn: 0'), findsOneWidget);
    expect(find.text('Đặt mục tiêu calo'), findsOneWidget);
    expect(find.text('Chưa ghi'), findsNWidgets(4));
    expect(server.requests.map((r) => r.headers['authorization']).toSet(), {
      'Bearer token-1',
    });
  });

  testWidgets('a saved meal lowers the energy left, deleting restores it', (
    tester,
  ) async {
    final server = FakeServer()..goal = {'dailyCalorieTargetKcal': 1600};
    await _open(tester, server);
    expect(find.bySemanticsLabel('1.600 kcal còn ăn được'), findsOneWidget);

    await _addMeal(tester);
    await _fill(tester, 'Món ăn', 'Phở bò');
    await _fill(tester, 'Calo (kcal, ước tính)', '420');
    await _tap(tester, find.text('Lưu'));

    expect(_lastBody(server, 'POST')['name'], 'Phở bò');
    expect(find.text('Phở bò'), findsOneWidget);
    expect(find.bySemanticsLabel('1.180 kcal còn ăn được'), findsOneWidget);
    expect(find.bySemanticsLabel('Đã ăn: 420'), findsOneWidget);

    // A tap only shows the record; deleting is chosen there, then confirmed.
    await _tap(tester, find.text('Phở bò'));
    expect(find.text('Calo (ước tính)'), findsOneWidget);
    expect(server.meals, hasLength(1));
    await _tap(tester, find.text('Xóa'));
    expect(server.meals, hasLength(1));
    await _tap(tester, find.widgetWithText(FilledButton, 'Xóa'));

    expect(server.meals, isEmpty);
    expect(find.bySemanticsLabel('1.600 kcal còn ăn được'), findsOneWidget);
  });

  testWidgets('a meal can be changed and keeps its time', (tester) async {
    final eatenAt = DateTime.now().subtract(const Duration(minutes: 1));
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 1600}
      ..meals.add(_meal('Bún chả', 500, eatenAt));
    await _open(tester, server);

    await _tap(tester, find.text('Bún chả'));
    await _tap(tester, find.widgetWithText(FilledButton, 'Sửa'));
    expect(find.text('Sửa bữa ăn'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, '500'), findsOneWidget);
    await _fill(tester, 'Calo (kcal, ước tính)', '650');
    await _tap(tester, find.text('Lưu'));

    final body = _lastBody(server, 'PATCH');
    expect(server.requests.where((r) => r.method == 'POST'), isEmpty);
    expect(body['name'], 'Bún chả');
    expect(body['mealType'], 'lunch');
    expect(body['eatenAt'], eatenAt.toUtc().toIso8601String());
    expect(find.bySemanticsLabel('950 kcal còn ăn được'), findsOneWidget);
  });

  testWidgets('a workout can be changed and keeps its muscles', (tester) async {
    final server = FakeServer()
      ..exercises.add({
        'id': 'w1',
        'activity': 'Hít đất',
        'durationMinutes': 20,
        'caloriesBurnedKcal': null,
        'performedAt': DateTime.now().toUtc().toIso8601String(),
        'muscleGroups': ['chest'],
        'note': null,
      });
    await _open(tester, server);

    await _tap(tester, find.text('Hít đất'));
    expect(find.text('Nhóm cơ'), findsOneWidget);
    await _tap(tester, find.widgetWithText(FilledButton, 'Sửa'));
    await _fill(tester, 'Thời lượng (phút)', '35');
    await _tap(tester, find.text('Lưu'));

    expect(_lastBody(server, 'PATCH')['muscleGroups'], ['chest']);
    expect(_lastBody(server, 'PATCH')['durationMinutes'], 35);
    expect(find.text('35 phút'), findsOneWidget);
  });

  testWidgets('says without judgement when the target is passed', (
    tester,
  ) async {
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 1200}
      ..meals.add(_meal('Cơm gà', 1500, DateTime.now()));
    await _open(tester, server);

    expect(find.bySemanticsLabel('300 kcal vượt mục tiêu'), findsOneWidget);
    expect(find.bySemanticsLabel('Không ăn quá: 1.200'), findsOneWidget);
    expect(find.bySemanticsLabel('Đã ăn: 1.500'), findsOneWidget);
  });

  testWidgets('shows what a workout adds to the target', (tester) async {
    final now = DateTime.now();
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 1600}
      ..meals.add(_meal('Cơm gà', 600, now))
      ..exercises.add({
        'id': 'w1',
        'activity': 'Chạy bộ',
        'durationMinutes': 30,
        'caloriesBurnedKcal': 200,
        'performedAt': now.toUtc().toIso8601String(),
        'muscleGroups': ['legs'],
        'note': null,
      });
    await _open(tester, server);

    expect(find.bySemanticsLabel('Tập đốt thêm: +200'), findsOneWidget);
    expect(find.bySemanticsLabel('1.200 kcal còn ăn được'), findsOneWidget);
  });

  testWidgets('a target needs the confirmation and the safe minimum', (
    tester,
  ) async {
    final server = FakeServer();
    await _open(tester, server);

    await _tap(tester, find.text('Đặt mục tiêu calo'));
    await _fill(tester, 'Calo nạp (kcal)', '900');
    await _tap(tester, find.text('Lưu'));

    expect(find.text('Nhập số từ 1200 đến 6000.'), findsOneWidget);
    expect(find.text('Cần xác nhận trước khi đặt mục tiêu.'), findsOneWidget);
    expect(server.goal, isNull);

    await _fill(tester, 'Calo nạp (kcal)', '1600');
    await _tap(tester, find.byType(Checkbox));
    await _tap(tester, find.text('Lưu'));

    expect(_lastBody(server, 'PUT')['eligibilityConfirmed'], isTrue);
    expect(find.bySemanticsLabel('1.600 kcal còn ăn được'), findsOneWidget);
  });

  testWidgets('a workout lights the picked muscles on the training tab', (
    tester,
  ) async {
    final server = FakeServer();
    await _open(tester, server);

    await _tap(tester, find.byTooltip('Tập'));
    expect(find.text('Chưa ghi nhóm cơ nào trong ngày này.'), findsOneWidget);

    await _tap(tester, find.widgetWithText(FilledButton, 'Buổi tập'));
    await _fill(tester, 'Bài tập', 'Hít đất');
    await _fill(tester, 'Thời lượng (phút)', '20');
    await _tap(tester, find.widgetWithText(FilterChip, 'Ngực'));
    await _tap(tester, find.widgetWithText(FilterChip, 'Tay'));
    await _tap(tester, find.text('Lưu'));

    expect(_lastBody(server, 'POST')['muscleGroups'], ['chest', 'arms']);
    expect(find.text('Đã tập: Ngực, Tay'), findsOneWidget);
    expect(find.text('20 phút'), findsWidgets);

    await _tap(tester, find.byTooltip('Hôm nay'));
    expect(find.text('Hôm nay bạn tập ngực và tay'), findsOneWidget);
    expect(find.text('Hít đất'), findsOneWidget);

    await _tap(tester, find.text('Xem hình cơ →'));
    expect(find.text('Đã tập: Ngực, Tay'), findsOneWidget);
  });

  testWidgets('the training tab opens a workout and deletes it from there', (
    tester,
  ) async {
    final server = FakeServer()
      ..exercises.add({
        'id': 'w1',
        'activity': 'Chạy bộ',
        'durationMinutes': 30,
        'caloriesBurnedKcal': 200,
        'performedAt': DateTime.now().toUtc().toIso8601String(),
        'muscleGroups': ['legs'],
        'note': null,
      });
    await _open(tester, server);
    await _tap(tester, find.byTooltip('Tập'));
    expect(find.text('Buổi tập · 200 kcal'), findsOneWidget);

    await _tap(tester, find.text('Chạy bộ'));
    expect(find.text('Nhóm cơ'), findsOneWidget);
    expect(server.exercises, hasLength(1));
    await _tap(tester, find.text('Xóa'));
    await _tap(tester, find.widgetWithText(FilledButton, 'Xóa'));

    expect(server.exercises, isEmpty);
    expect(find.text('Chưa có buổi tập nào trong ngày này.'), findsOneWidget);
  });

  testWidgets('says calories were not entered instead of showing zero', (
    tester,
  ) async {
    final server = FakeServer()
      ..exercises.add({
        'id': 'w1',
        'activity': 'Chạy bộ',
        'durationMinutes': 30,
        'caloriesBurnedKcal': null,
        'performedAt': DateTime.now().toUtc().toIso8601String(),
        'muscleGroups': ['legs'],
        'note': null,
      });
    await _open(tester, server);
    await _tap(tester, find.byTooltip('Tập'));

    expect(find.text('Chưa nhập calo'), findsOneWidget);
    expect(find.text('0 kcal · Số calo là ước tính.'), findsNothing);
  });

  testWidgets('keeps the form open and explains a failed save', (tester) async {
    final server = FakeServer();
    await _open(tester, server);

    await _addMeal(tester);
    await _fill(tester, 'Món ăn', 'Phở');
    await _fill(tester, 'Calo (kcal, ước tính)', '400');
    server.failWith = 500;
    await _tap(tester, find.text('Lưu'));

    expect(find.text('Máy chủ đang gặp lỗi. Thử lại sau.'), findsOneWidget);
    expect(find.text('Thêm bữa ăn'), findsOneWidget);
  });

  testWidgets('offers a retry when the day cannot be loaded', (tester) async {
    final server = FakeServer()..failWith = 500;
    await _open(tester, server);

    expect(find.text('Máy chủ đang gặp lỗi. Thử lại sau.'), findsOneWidget);
    server.failWith = null;
    await _tap(tester, find.text('Thử lại'));

    expect(find.text('Chưa ghi'), findsNWidgets(4));
  });

  testWidgets('a rejected token signs out', (tester) async {
    await _open(tester, FakeServer()..failWith = 401);

    expect(_signedOut, isTrue);
  });

  testWidgets('signing out is on the profile and asks first', (tester) async {
    await _open(tester, FakeServer());
    expect(find.text('Đăng xuất'), findsNothing);

    await _tap(tester, find.byTooltip('Hồ sơ'));
    await _tap(tester, find.widgetWithText(OutlinedButton, 'Đăng xuất'));
    await _tap(tester, find.text('Hủy'));
    expect(_signedOut, isFalse);

    await _tap(tester, find.widgetWithText(OutlinedButton, 'Đăng xuất'));
    await _tap(tester, find.widgetWithText(FilledButton, 'Đăng xuất'));
    expect(_signedOut, isTrue);
  });

  testWidgets('does not overflow with large text', (tester) async {
    final server = FakeServer()..goal = {'dailyCalorieTargetKcal': 1600};
    await _open(tester, server, textScale: 2);
    expect(tester.takeException(), isNull);

    for (final tab in ['Tập', 'Hồ sơ']) {
      await _tap(tester, find.byTooltip(tab));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('does not overflow with large text and records', (tester) async {
    final now = DateTime.now();
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 6000}
      ..meals.add(_meal('Cơm tấm sườn bì chả trứng ốp la', 10000, now));
    await _open(tester, server, textScale: 2);

    expect(tester.takeException(), isNull);

    await _tap(tester, find.text('Cơm tấm sườn bì chả trứng ốp la'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows past days and adds records to them', (tester) async {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1, 12);
    final server = FakeServer()..meals.add(_meal('Bún chả', 500, yesterday));
    await _open(tester, server);

    expect(find.text('Bún chả'), findsNothing);
    final next = find.widgetWithIcon(IconButton, Icons.chevron_right);
    expect(tester.widget<IconButton>(next).onPressed, isNull);

    await _tap(tester, find.byTooltip('Ngày trước'));
    expect(find.text('Hôm qua'), findsOneWidget);
    expect(find.text('Bún chả'), findsOneWidget);

    await _addMeal(tester);
    await _fill(tester, 'Món ăn', 'Chè');
    await _fill(tester, 'Calo (kcal, ước tính)', '200');
    await _tap(tester, find.text('Lưu'));

    final eatenAt = DateTime.parse(
      _lastBody(server, 'POST')['eatenAt']! as String,
    ).toLocal();
    expect(eatenAt.day, yesterday.day);
    expect(find.text('Chè'), findsOneWidget);

    await _tap(tester, find.byTooltip('Ngày sau'));
    expect(find.text('Chưa ghi'), findsNWidgets(4));
  });
}
