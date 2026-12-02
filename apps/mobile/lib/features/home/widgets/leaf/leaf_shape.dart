import 'dart:ui';

/// The outline of the Nori leaf.
abstract final class LeafShape {
  /// Area of the leaf itself, in the units of its path.
  static const bounds = Rect.fromLTRB(262, 128, 786, 810);

  /// Area of the drawing, with room for the outline.
  static const stage = Rect.fromLTRB(246, 112, 802, 826);

  static final Path path = Path()
    ..moveTo(670, 134)
    ..cubicTo(690, 128, 695, 142, 695, 165)
    ..cubicTo(702, 270, 784, 330, 786, 485)
    ..cubicTo(790, 665, 660, 810, 495, 810)
    ..cubicTo(350, 810, 262, 705, 262, 575)
    ..cubicTo(262, 410, 370, 290, 520, 208)
    ..cubicTo(590, 172, 645, 140, 670, 134)
    ..close();
}
