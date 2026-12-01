import 'package:flutter_test/flutter_test.dart';
import 'package:nori/app.dart';

void main() {
  testWidgets('home shows the Vietnamese empty state', (tester) async {
    await tester.pumpWidget(const NoriApp());
    await tester.pumpAndSettle();

    expect(find.text('Chưa có ghi nhận nào'), findsOneWidget);
  });
}
