import 'dart:ui';

import '../models/exercise.dart';

/// The drawings of the body figure, 110 by 172 units.
///
/// Each list is a start point followed by cubic segments (two control points
/// and an end point), drawn for the left half and mirrored for the right.
abstract final class BodyShapes {
  static const size = Size(110, 172);

  static const head = Rect.fromLTRB(45, 3, 65, 28);

  /// From the neck, down the outside, up the inside to the crotch.
  static const _outline = <double>[
    50, 26, //
    50, 29, 50, 31, 50, 33,
    46, 37, 40, 36, 34, 39,
    27, 42, 24, 47, 24, 55,
    23, 63, 20, 72, 18, 80,
    14, 89, 13, 98, 11, 108,
    8, 114, 9, 120, 13, 121,
    17, 120, 18, 114, 18, 108,
    22, 99, 24, 90, 26, 82,
    29, 74, 32, 66, 35, 59,
    37, 69, 40, 77, 40, 86,
    40, 93, 36, 99, 37, 106,
    35, 117, 38, 126, 40, 134,
    37, 144, 43, 157, 45, 167,
    44, 169, 42, 170, 43, 172,
    46, 172, 49, 172, 52, 172,
    52, 170, 51, 169, 51, 167,
    52, 156, 55, 146, 52, 134,
    53, 126, 54, 117, 55, 110,
  ];

  static const _shoulder = <double>[
    36, 40, //
    29, 41, 25, 47, 25, 56,
    30, 56, 34, 52, 37, 47,
    38, 44, 38, 42, 36, 40,
  ];

  static const _upperArm = <double>[
    25, 59, //
    22, 65, 20, 72, 20, 79,
    22, 81, 24, 81, 26, 79,
    29, 72, 32, 66, 33, 59,
    30, 57, 27, 57, 25, 59,
  ];

  static const _forearm = <double>[
    19, 84, //
    15, 90, 13, 99, 12, 107,
    14, 109, 16, 109, 17, 107,
    21, 99, 23, 91, 24, 84,
    22, 82, 21, 82, 19, 84,
  ];

  static const _chest = <double>[
    54, 43, //
    48, 40, 40, 42, 37, 50,
    38, 60, 46, 64, 54, 60,
    54, 54, 54, 48, 54, 43,
  ];

  static const _core = <double>[
    54, 65, //
    51, 64, 48, 65, 46, 67,
    46, 80, 48, 94, 52, 103,
    53, 104, 54, 104, 54, 104,
    54, 91, 54, 78, 54, 65,
  ];

  static const _back = <double>[
    54, 36, //
    49, 40, 42, 41, 38, 48,
    37, 61, 41, 75, 46, 85,
    49, 88, 52, 90, 54, 91,
    54, 73, 54, 54, 54, 36,
  ];

  static const _glute = <double>[
    54, 96, //
    47, 92, 39, 96, 39, 105,
    40, 114, 50, 116, 54, 111,
    54, 106, 54, 101, 54, 96,
  ];

  static const _thigh = <double>[
    40, 116, //
    38, 122, 39, 129, 41, 132,
    44, 134, 48, 134, 51, 132,
    53, 127, 54, 120, 53, 116,
    49, 113, 44, 113, 40, 116,
  ];

  static const _calf = <double>[
    41, 139, //
    39, 147, 43, 156, 45, 164,
    46, 165, 49, 165, 50, 164,
    51, 156, 54, 147, 51, 139,
    48, 136, 44, 136, 41, 139,
  ];

  static double _mirror(double x) => size.width - x;

  static Path _half(List<double> points, {bool mirrored = false}) {
    double x(int i) => mirrored ? _mirror(points[i]) : points[i];
    final path = Path()..moveTo(x(0), points[1]);
    for (var i = 2; i < points.length; i += 6) {
      path.cubicTo(
        x(i),
        points[i + 1],
        x(i + 2),
        points[i + 3],
        x(i + 4),
        points[i + 5],
      );
    }
    return path..close();
  }

  static Path _pair(List<double> points) =>
      _half(points)..addPath(_half(points, mirrored: true), Offset.zero);

  /// The whole outline as one path: down the left side, back up the right.
  static Path _body() {
    final path = Path()..moveTo(_outline[0], _outline[1]);
    for (var i = 2; i < _outline.length; i += 6) {
      path.cubicTo(
        _outline[i],
        _outline[i + 1],
        _outline[i + 2],
        _outline[i + 3],
        _outline[i + 4],
        _outline[i + 5],
      );
    }
    // Each segment backwards: its controls swap and it ends where it began.
    for (var i = _outline.length - 6; i >= 2; i -= 6) {
      path.cubicTo(
        _mirror(_outline[i + 2]),
        _outline[i + 3],
        _mirror(_outline[i]),
        _outline[i + 1],
        _mirror(_outline[i - 2]),
        _outline[i - 1],
      );
    }
    return path..close();
  }

  /// Without the head, which is drawn on its own so that they do not cancel.
  static final Path silhouette = _body();

  static final Map<MuscleGroup, Path> _both = {
    MuscleGroup.shoulders: _pair(_shoulder),
    MuscleGroup.arms: _pair(_upperArm)..addPath(_pair(_forearm), Offset.zero),
    MuscleGroup.legs: _pair(_thigh)..addPath(_pair(_calf), Offset.zero),
  };

  static final Map<MuscleGroup, Path> front = {
    ..._both,
    MuscleGroup.chest: _pair(_chest),
    MuscleGroup.core: _pair(_core),
  };

  static final Map<MuscleGroup, Path> back = {
    ..._both,
    MuscleGroup.back: _pair(_back),
    MuscleGroup.glutes: _pair(_glute),
  };
}
