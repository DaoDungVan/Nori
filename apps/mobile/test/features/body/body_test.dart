import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/body/body_gate.dart';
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
      home: BodyGate(
        api: ApiClient(token: 'token-1', client: server.client),
        onSignOut: () {},
        child: const Scaffold(body: Text('the app')),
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

Future<void> _enter(WidgetTester tester) async {
  await _fill(tester, 'Chiều cao (cm)', '170');
  await _fill(tester, 'Cân nặng (kg)', '65,3');
  await _fill(tester, 'Năm sinh', '2004');
  await _tap(tester, find.widgetWithText(ChoiceChip, 'Nam'));
  await _tap(tester, find.widgetWithText(ChoiceChip, 'Ngồi là chính'));
  await _tap(tester, find.text('Tính cho tôi'));
}

void main() {
  testWidgets('asks a new user, then sets the picked target', (tester) async {
    final server = FakeServer()..profile = null;
    await _open(tester, server);
    expect(find.text('the app'), findsNothing);

    await _tap(tester, find.text('Tính cho tôi'));
    expect(find.text('Bạn chọn một mục nhé.'), findsNWidgets(2));
    expect(server.profile, isNull);

    await _enter(tester);
    expect(server.profile?['weightKg'], 65.3);
    expect(server.profile?['activityLevel'], 'mostly_sitting');
    expect(find.text('1.929 kcal'), findsOneWidget);
    expect(find.textContaining('Mốc ăn bạn đang đặt'), findsNothing);

    await _tap(tester, find.text('Giảm cân'));
    await _tap(tester, find.text('Dùng mốc này'));
    expect(server.goal, isNull, reason: 'needs the confirmation first');

    await _tap(tester, find.byType(Checkbox));
    await _tap(tester, find.text('Dùng mốc này'));
    expect(server.goal?['dailyCalorieTargetKcal'], 1430);
    expect(find.text('the app'), findsOneWidget);
  });

  testWidgets('shows the saved target beside the new numbers', (tester) async {
    final server = FakeServer()
      ..profile = null
      ..goal = {'dailyCalorieTargetKcal': 1600};
    await _open(tester, server);
    await _enter(tester);

    expect(
      find.text('Mốc ăn bạn đang đặt: 1.600 kcal mỗi ngày.'),
      findsOneWidget,
    );
  });

  testWidgets('offers no target to someone under 18', (tester) async {
    final server = FakeServer()
      ..profile = null
      ..nextEstimate = {'limit': 'under_age'};
    await _open(tester, server);
    await _enter(tester);

    expect(find.text('Giảm cân'), findsNothing);
    expect(find.text('Giữ nguyên cân nặng'), findsNothing);
    await _tap(tester, find.text('Vào app'));
    expect(find.text('the app'), findsOneWidget);
  });

  testWidgets('does not ask again, nor lock out on a failure', (tester) async {
    await _open(tester, FakeServer());
    expect(find.text('the app'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await _open(tester, FakeServer()..failing.add('body-profile'));
    expect(find.text('the app'), findsOneWidget);
  });

  testWidgets('fits large text on a narrow screen', (tester) async {
    final server = FakeServer()..profile = null;
    await _open(tester, server, textScale: 2);
    await _enter(tester);

    expect(tester.takeException(), isNull);
  });
}
