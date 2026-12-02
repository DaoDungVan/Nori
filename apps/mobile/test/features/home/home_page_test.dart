import 'package:flutter_test/flutter_test.dart';
import 'package:nori/app.dart';

void main() {
  testWidgets('home shows the Vietnamese empty state', (tester) async {
    // The mascot loops forever unless motion is reduced.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    await tester.pumpWidget(const NoriApp());
    await tester.pumpAndSettle();

    expect(find.text('Chưa có ghi nhận nào'), findsOneWidget);
    expect(find.bySemanticsLabel('Linh vật lá của Nori'), findsOneWidget);
  });
}
