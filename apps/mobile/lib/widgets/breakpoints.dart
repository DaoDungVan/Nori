import 'package:flutter/widgets.dart';

/// Widths that decide the layout, shared by the web and the phone app.
abstract final class Breakpoints {
  /// From this window width on: side navigation and two columns.
  static const wide = 960.0;

  /// Widest a single column of content gets.
  static const column = 640.0;

  /// Widest the two columns get.
  static const dashboard = 1100.0;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= wide;
}
