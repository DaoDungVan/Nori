import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/body/body_gate.dart';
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
  SharedPreferences.setMockInitialValues({});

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

Future<void> _enter(
  WidgetTester tester, {
  String year = '2004',
  String sex = 'Nam',
}) async {
  await _fill(tester, 'Chiều cao (cm)', '170');
  await _fill(tester, 'Cân nặng (kg)', '65,3');
  await _fill(tester, 'Năm sinh', year);
  await _tap(tester, find.widgetWithText(ChoiceChip, sex));
  await _tap(tester, find.widgetWithText(ChoiceChip, 'Làm văn phòng'));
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

  testWidgets('lets "other" be typed and placed by the model', (tester) async {
    final server = FakeServer()
      ..profile = null
      ..guessedLevel = 'on_feet';
    await _open(tester, server);
    await _fill(tester, 'Chiều cao (cm)', '170');
    await _fill(tester, 'Cân nặng (kg)', '65');
    await _fill(tester, 'Năm sinh', '2000');
    await _tap(tester, find.widgetWithText(ChoiceChip, 'Nữ'));
    await _tap(tester, find.widgetWithText(ChoiceChip, 'Khác'));
    expect(find.text('Ngồi là chính'), findsNothing);

    await _tap(tester, find.text('Tính cho tôi'));
    expect(server.profile, isNull, reason: 'no level yet');

    await _fill(tester, 'Bạn làm việc gì?', 'chạy xe giao hàng');
    await _tap(tester, find.text('Để AI xếp mức'));
    expect(
      find.text('Tính gần đúng theo mức: Đứng, đi lại nhiều.'),
      findsOneWidget,
    );
    await _tap(tester, find.text('Tính cho tôi'));
    expect(server.profile?['activityLevel'], 'on_feet');
  });

  testWidgets('offers the levels when the model cannot be used', (
    tester,
  ) async {
    final server = FakeServer()
      ..profile = null
      ..failing.add('activity-level');
    await _open(tester, server);
    await _fill(tester, 'Năm sinh', '2000');
    await _tap(tester, find.widgetWithText(ChoiceChip, 'Khác'));
    await _fill(tester, 'Bạn làm việc gì?', 'làm vườn');
    await _tap(tester, find.text('Để AI xếp mức'));

    expect(find.textContaining('Chưa xếp được'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'Ngồi là chính'), findsOneWidget);
  });

  testWidgets('suggests losing above the band, without picking it', (
    tester,
  ) async {
    final server = FakeServer()
      ..profile = null
      ..nextEstimate = {
        ...FakeServer.estimate,
        'bmi': 27.6,
        'weightBand': 'above',
        'referenceWeightKg': {'min': 54, 'max': 66},
      };
    await _open(tester, server);
    await _enter(tester, sex: 'Nữ');

    expect(find.text('BMI của bạn: 27,6'), findsOneWidget);
    expect(
      find.text('Khoảng tham khảo cho chiều cao của bạn: 54–66 kg.'),
      findsOneWidget,
    );
    expect(find.text('Giảm cân · Gợi ý'), findsOneWidget);
    expect(find.byIcon(Icons.radio_button_checked), findsNothing);
    expect(
      find.text('Tôi không mang thai và không có rối loạn ăn uống.'),
      findsOneWidget,
    );
  });

  testWidgets('puts keeping the weight first within the band', (tester) async {
    final server = FakeServer()
      ..profile = null
      ..nextEstimate = {
        ...FakeServer.estimate,
        'bmi': 22.4,
        'weightBand': 'within',
      };
    await _open(tester, server);
    await _enter(tester);

    final keep = find.text('Giữ nguyên cân nặng · Gợi ý');
    expect(
      tester.getTopLeft(keep).dy,
      lessThan(tester.getTopLeft(find.text('Giảm cân')).dy),
    );
    expect(find.text('Tôi không có rối loạn ăn uống.'), findsOneWidget);
  });

  testWidgets('still confirms the age of someone who may be 17', (
    tester,
  ) async {
    final server = FakeServer()..profile = null;
    await _open(tester, server);
    await _enter(tester, year: '${DateTime.now().year - 18}');

    expect(
      find.text('Tôi đủ 18 tuổi và không có rối loạn ăn uống.'),
      findsOneWidget,
    );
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
