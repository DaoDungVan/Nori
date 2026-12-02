import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/exercise/models/exercise.dart';
import 'package:nori/features/exercise/widgets/body_figure.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/features/home/widgets/leaf/mini_leaf.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';
import 'package:nori/theme/leaf_colors.dart';

import 'fake_server.dart';

// The other widget tests turn motion off; these run it.
Future<void> _pump(WidgetTester tester, Widget child) => tester.pumpWidget(
  MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: AppTheme.light(),
    home: Scaffold(body: SingleChildScrollView(child: child)),
  ),
);

Future<void> _frames(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  testWidgets('a leaf keeps drawing while it is touched', (tester) async {
    var taps = 0;
    await _pump(
      tester,
      Center(
        child: MiniLeaf(
          level: 0.7,
          tone: LeafColors.light.remaining,
          onTap: () => taps++,
        ),
      ),
    );
    await _frames(tester);
    await tester.tap(find.byType(MiniLeaf));
    await tester.drag(find.byType(MiniLeaf), const Offset(40, 0));
    await _frames(tester);

    expect(taps, 1);
    expect(tester.takeException(), isNull);
    expect(tester.hasRunningAnimations, isTrue);
  });

  testWidgets('the trained muscles keep glowing', (tester) async {
    await _pump(tester, const BodyFigure(trained: {MuscleGroup.chest}));
    await _frames(tester);

    expect(tester.takeException(), isNull);
    expect(tester.hasRunningAnimations, isTrue);
  });

  testWidgets('a visited tab is kept as it was, and tabs are equal', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.light(),
        home: HomePage(
          name: 'An',
          api: ApiClient(token: 'token-1', client: FakeServer().client),
          onSignOut: () {},
        ),
      ),
    );
    await _frames(tester);

    final leaf = tester.state(find.byType(MiniLeaf).first);
    double width(String tab) => tester.getSize(find.byTooltip(tab)).width;
    expect(width('Tập'), width('Hôm nay'));
    expect(width('Hồ sơ'), width('Hôm nay'));

    for (final tab in ['Tập', 'Hồ sơ', 'Hôm nay']) {
      await tester.tap(find.byTooltip(tab));
      await _frames(tester);
      expect(tester.takeException(), isNull);
    }
    // The leaves did not fill up again from nothing.
    expect(tester.state(find.byType(MiniLeaf).first), same(leaf));
  });
}
