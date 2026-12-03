import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/home/day_controller.dart';
import 'package:nori/features/nutrition/photo_picker.dart';
import 'package:nori/features/nutrition/widgets/meal_form.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';

import 'home/fake_server.dart';

/// A one-pixel PNG.
final _picture = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk'
  'YPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

class _Picker implements PhotoPicker {
  _Picker({this.bytes, this.fails = false});

  final Uint8List? bytes;
  final bool fails;

  @override
  bool get hasCamera => true;

  @override
  Future<Uint8List?> pick({required bool camera, double maxSide = 1024}) async {
    if (fails) throw PlatformException(code: 'camera_access_denied');
    return bytes;
  }
}

Future<void> _open(
  WidgetTester tester,
  FakeServer server,
  PhotoPicker picker,
) async {
  tester.view.physicalSize = const Size(360, 1800);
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
      home: Scaffold(
        body: MealForm(day: day, picker: picker),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a photo fills the meal and is saved with it', (tester) async {
    final server = FakeServer()
      ..canEstimate = true
      ..guesses = [
        {'name': 'Phở bò (1 tô)', 'caloriesKcal': 450},
      ];
    await _open(tester, server, _Picker(bytes: _picture));
    expect(find.textContaining('đừng để lộ người'), findsOneWidget);

    await _tap(tester, 'Chụp món ăn');

    expect(find.text('Phở bò (1 tô)'), findsOneWidget);
    expect(find.text('450'), findsOneWidget);
    expect(server.meals, isEmpty);

    await _tap(tester, 'Lưu');

    expect(server.meals.single['name'], 'Phở bò (1 tô)');
    expect(server.photos.values.single, base64Encode(_picture));
  });

  testWidgets('without the model the photo is only attached', (tester) async {
    final server = FakeServer();
    await _open(tester, server, _Picker(bytes: _picture));

    await _tap(tester, 'Chọn ảnh');

    expect(find.text('Bỏ ảnh'), findsOneWidget);
    expect(
      server.requests.where((request) => request.method == 'POST'),
      isEmpty,
    );
  });

  testWidgets('says so when the camera cannot be opened', (tester) async {
    await _open(tester, FakeServer(), _Picker(fails: true));

    await _tap(tester, 'Chụp món ăn');

    expect(find.textContaining('Kiểm tra quyền'), findsOneWidget);
  });
}
