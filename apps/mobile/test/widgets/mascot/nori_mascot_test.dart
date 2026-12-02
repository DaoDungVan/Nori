import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/widgets/mascot/mascot_painter.dart';
import 'package:nori/widgets/mascot/mascot_pose.dart';
import 'package:nori/widgets/mascot/nori_mascot.dart';

Widget host({required bool reduceMotion}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: const Center(child: NoriMascot(label: 'mascot')),
  ),
);

MascotPose poseOf(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((paint) => paint.painter)
    .whereType<MascotPainter>()
    .single
    .pose;

void main() {
  testWidgets('moves by itself', (tester) async {
    await tester.pumpWidget(host(reduceMotion: false));
    final first = poseOf(tester);

    await tester.pump(const Duration(milliseconds: 700));

    expect(poseOf(tester), isNot(first));
  });

  testWidgets('jumps with happy eyes when tapped', (tester) async {
    await tester.pumpWidget(host(reduceMotion: false));

    await tester.tap(find.byType(NoriMascot));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(poseOf(tester).happy, isTrue);
    expect(poseOf(tester).lift, greaterThan(50));
  });

  testWidgets('stays still when motion is reduced', (tester) async {
    await tester.pumpWidget(host(reduceMotion: true));
    await tester.tap(find.byType(NoriMascot));

    // Completes only when nothing is animating.
    await tester.pumpAndSettle();

    expect(poseOf(tester), const MascotPose());
  });

  test('eyes close during a blink', () {
    expect(MascotPose.at(0.2).eyeOpen, 0);
    expect(MascotPose.at(0.5).eyeOpen, 1);
  });
}
