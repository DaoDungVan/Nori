import 'package:flutter_test/flutter_test.dart';
import 'package:nori/theme/app_theme.dart';

void main() {
  test('buttons and chips keep the bundled font', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      for (final style in [
        theme.filledButtonTheme.style,
        theme.outlinedButtonTheme.style,
      ]) {
        expect(style?.textStyle?.resolve({})?.fontFamily, 'BeVietnamPro');
      }
      expect(theme.chipTheme.labelStyle?.fontFamily, 'BeVietnamPro');
      expect(theme.textTheme.labelLarge?.fontFamily, 'BeVietnamPro');
    }
  });
}
