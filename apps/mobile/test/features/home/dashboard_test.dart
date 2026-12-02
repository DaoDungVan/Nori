import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/features/home/widgets/floating_tabs.dart';
import 'package:nori/features/home/widgets/leaf/nori_gauge.dart';
import 'package:nori/features/home/widgets/side_nav.dart';
import 'package:nori/features/nutrition/meal_history.dart';
import 'package:nori/features/nutrition/models/meal.dart';
import 'package:nori/features/nutrition/over_target.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';

import 'fake_server.dart';

Future<void> _open(
  WidgetTester tester,
  FakeServer server, {
  Size size = const Size(360, 800),
  double textScale = 1,
}) async {
  tester.platformDispatcher
    ..accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    )
    ..textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  tester.view.physicalSize = size;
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

DateTime _daysAgo(int days) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day - days, 12);
}

Map<String, Object?> _meal(String id, String name, int kcal, DateTime at) => {
  'id': id,
  'mealType': 'lunch',
  'name': name,
  'caloriesKcal': kcal,
  'eatenAt': at.toUtc().toIso8601String(),
  'note': null,
};

Map<String, Object?> _posted(FakeServer server) =>
    jsonDecode(server.requests.lastWhere((r) => r.method == 'POST').body)
        as Map<String, Object?>;

Meal _eaten(String name, int kcal, DateTime at) => Meal(
  id: '$name$at',
  mealType: MealType.lunch,
  name: name,
  caloriesKcal: kcal,
  eatenAt: at,
);

void main() {
  test('a day without records has no amount, which is not zero', () {
    final days = dailyEnergy([
      _eaten('Phở', 400, _daysAgo(1)),
      _eaten('Chè', 200, _daysAgo(1)),
    ], _daysAgo(0));

    expect(days, hasLength(7));
    expect(days[5].kcal, 600);
    expect(days.last.kcal, isNull);
  });

  test('only repeated meals are frequent, however they are capitalised', () {
    final frequent = frequentMeals([
      _eaten('Phở bò', 400, _daysAgo(3)),
      _eaten('phở bò ', 450, _daysAgo(1)),
      _eaten('Chè', 200, _daysAgo(2)),
    ]);

    expect(frequent.single.count, 2);
    expect(frequent.single.latest.caloriesKcal, 450);
  });

  testWidgets('an empty meal slot adds a meal of its type', (tester) async {
    final server = FakeServer();
    await _open(tester, server);

    await _tap(tester, find.byKey(const ValueKey('add-dinner')));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Món ăn'),
      'Cháo',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Calo (kcal, ước tính)'),
      '300',
    );
    await _tap(tester, find.text('Lưu'));

    expect(_posted(server)['mealType'], 'dinner');
    expect(find.text('Chưa ghi'), findsNWidgets(3));
  });

  testWidgets('the week shows recorded days and says which are missing', (
    tester,
  ) async {
    final server = FakeServer()..meals.add(_meal('1', 'Bún', 500, _daysAgo(3)));
    await _open(tester, server);

    expect(
      find.text('Trung bình 1 ngày trước đã ghi: 500 kcal'),
      findsOneWidget,
    );
    // A bar is labelled "T4 2/12: 500 kcal".
    expect(
      find.bySemanticsLabel(RegExp(r'^(T\d|CN) \d+/\d+: 500 kcal$')),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(RegExp(r': chưa ghi$')), findsNWidgets(6));
  });

  testWidgets('a frequent meal is added again with one tap', (tester) async {
    final server = FakeServer()
      ..meals.add(_meal('1', 'Phở bò', 420, _daysAgo(2)))
      ..meals.add(_meal('2', 'Phở bò', 420, _daysAgo(4)));
    await _open(tester, server);

    await _tap(tester, find.bySemanticsLabel('Thêm Phở bò'));

    expect(_posted(server)['name'], 'Phở bò');
    expect(_posted(server)['caloriesKcal'], 420);
    expect(server.meals, hasLength(3));
    expect(find.text('Đã thêm Phở bò'), findsOneWidget);
  });

  testWidgets('a wide window gets side navigation', (tester) async {
    await _open(tester, FakeServer(), size: const Size(1280, 800));

    expect(find.byType(SideNav), findsOneWidget);
    expect(find.byType(FloatingTabs), findsNothing);
    expect(tester.getSize(find.byType(SideNav)).height, 800);
    await _tap(tester, find.widgetWithText(FilledButton, 'Bữa ăn'));
    expect(find.text('Thêm bữa ăn'), findsOneWidget);
  });

  testWidgets('a narrow window keeps the floating tabs', (tester) async {
    await _open(tester, FakeServer());

    expect(find.byType(FloatingTabs), findsOneWidget);
    expect(find.byType(SideNav), findsNothing);
  });

  testWidgets('nothing overflows at any width, even with large text', (
    tester,
  ) async {
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 6000}
      ..meals.add(
        _meal('1', 'Cơm tấm sườn bì chả trứng ốp la', 10000, _daysAgo(0)),
      )
      ..meals.add(_meal('2', 'Phở bò', 9000, _daysAgo(1)))
      ..meals.add(_meal('3', 'Phở bò', 9000, _daysAgo(2)));

    for (final width in [320.0, 700.0, 960.0, 1440.0]) {
      for (final scale in [1.0, 2.0]) {
        await _open(tester, server, size: Size(width, 800), textScale: scale);
        expect(tester.takeException(), isNull, reason: '$width x$scale');
        await tester.pumpWidget(const SizedBox());
      }
    }
  });

  testWidgets('delete still works if the window is resized meanwhile', (
    tester,
  ) async {
    final server = FakeServer()
      ..meals.add(_meal('1', 'Bún chả', 500, _daysAgo(0)));
    await _open(tester, server);

    await _tap(tester, find.text('Bún chả'));
    tester.view.physicalSize = const Size(1280, 800);
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Xóa'));
    await _tap(tester, find.widgetWithText(FilledButton, 'Xóa'));

    expect(server.meals, isEmpty);
  });

  test('the reminder gets stronger past 10% and 25% of the target', () {
    OverLevel at(int over) => overLevel(over: over, target: 2000);

    expect(at(0), OverLevel.none);
    expect(at(200), OverLevel.slight);
    expect(at(201), OverLevel.clear);
    expect(at(500), OverLevel.clear);
    expect(at(501), OverLevel.high);
    expect(overLevel(over: 500, target: null), OverLevel.none);
  });

  testWidgets('shows how far over the day is without blame', (tester) async {
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 1600}
      ..meals.add(_meal('1', 'Cơm', 1700, _daysAgo(0)));
    await _open(tester, server);

    expect(find.text('+100'), findsOneWidget);
    expect(find.text('Hơn mục tiêu một chút'), findsOneWidget);
    // Nori's face follows.
    NoriGauge nori() => tester.widget(find.byType(NoriGauge));
    expect(nori().mood, OverLevel.slight);
    expect(
      find.text('1.600 được ăn tối đa − 1.700 đã ăn = vượt 100'),
      findsOneWidget,
    );
    // Opening a day that is already over does not interrupt.
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('interrupts once when a meal takes today far over', (
    tester,
  ) async {
    final server = FakeServer()
      ..goal = {'dailyCalorieTargetKcal': 1600}
      ..meals.add(_meal('1', 'Cơm', 1500, _daysAgo(0)));
    await _open(tester, server);

    Future<void> add(String calories) async {
      await _tap(tester, find.byKey(const ValueKey('add-dinner')));
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Món ăn'),
        'Chè',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Calo (kcal, ước tính)'),
        calories,
      );
      await _tap(tester, find.text('Lưu'));
    }

    await add('600');
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('cứ ăn như bình thường'), findsWidgets);
    await _tap(tester, find.text('Đã hiểu'));

    // Already at the highest step: no second interruption.
    await _tap(tester, find.byTooltip('Thêm'));
    await _tap(tester, find.widgetWithText(FilledButton, 'Bữa ăn'));
    await tester.enterText(find.widgetWithText(TextFormField, 'Món ăn'), 'Kẹo');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Calo (kcal, ước tính)'),
      '50',
    );
    await _tap(tester, find.text('Lưu'));
    expect(find.byType(AlertDialog), findsNothing);
  });
}
