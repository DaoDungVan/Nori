import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/day_controller.dart';
import 'package:nori/features/nutrition/models/meal.dart';
import 'package:nori/features/nutrition/widgets/goal_form.dart';
import 'package:nori/features/nutrition/widgets/meal_form.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';

import 'home/fake_server.dart';

Future<void> _show(
  WidgetTester tester,
  FakeServer server,
  Widget Function(DayController day) form,
) async {
  tester.view.physicalSize = const Size(360, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final day = DayController(
    ApiClient(token: 'token-1', client: server.client),
    onUnauthorized: () {},
  );
  addTearDown(day.dispose);

  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      home: Scaffold(body: form(day)),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _ask(WidgetTester tester, String text) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'Bạn đã ăn uống gì?'),
    text,
  );
  await tester.tap(find.text('Để AI ước lượng calo'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('fills the meal from the guess without saving it', (
    tester,
  ) async {
    final server = FakeServer()
      ..canEstimate = true
      ..guesses = [
        {'name': 'Bún bò', 'caloriesKcal': 480},
        {'name': 'Cà phê sữa', 'caloriesKcal': 120},
      ];
    await _show(tester, server, (day) => MealForm(day: day));
    expect(
      find.textContaining('Câu bạn gõ được gửi cho Google'),
      findsOneWidget,
    );

    await _ask(tester, '1 tô bún bò, 1 ly cà phê sữa');

    expect(find.text('Bún bò, Cà phê sữa'), findsOneWidget);
    expect(find.text('600'), findsOneWidget);
    expect(find.textContaining('có thể sai'), findsOneWidget);
    expect(server.meals, isEmpty);
  });

  testWidgets('offers the model when changing a meal too', (tester) async {
    final server = FakeServer()..canEstimate = true;
    final meal = Meal(
      id: 'm1',
      mealType: MealType.lunch,
      name: 'Cơm gà',
      caloriesKcal: 650,
      eatenAt: DateTime(2026, 12, 3, 12),
    );
    await _show(tester, server, (day) => MealForm(day: day, meal: meal));

    expect(find.text('Để AI ước lượng calo'), findsOneWidget);
    expect(find.text('Cơm gà'), findsOneWidget);
  });

  testWidgets('says so when the model cannot answer', (tester) async {
    final server = FakeServer()..canEstimate = true;
    await _show(tester, server, (day) => MealForm(day: day));
    await _ask(tester, 'abc xyz');
    expect(find.textContaining('chưa nhận ra món'), findsOneWidget);

    server.failing.add('meal-estimate');
    await _ask(tester, 'abc xyz');
    expect(find.textContaining('Chưa ước lượng được'), findsOneWidget);
  });

  testWidgets('hides the model where it is not offered', (tester) async {
    await _show(tester, FakeServer(), (day) => MealForm(day: day));
    expect(find.text('Để AI ước lượng calo'), findsNothing);
  });

  testWidgets('offers a child no target form', (tester) async {
    final server = FakeServer();
    server.profile = {
      ...server.profile!,
      'estimate': {'limit': 'under_age'},
    };
    await _show(tester, server, (day) => GoalForm(day: day));

    expect(find.byType(Checkbox), findsNothing);
    expect(find.textContaining('người từ 18 tuổi'), findsOneWidget);
  });
}
