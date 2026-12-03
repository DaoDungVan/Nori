import 'dart:ui';

import '../pose.dart';

// Free weights and the bar.
// Points are in the order of Pose.of.

final deadliftMotion = Motion(
  Pose.of([
    (78, 31),
    (70, 36),
    (70, 48),
    (70, 60),
    (50, 50),
    (66, 57),
    (60, 72),
  ]),
  Pose.of([
    (60, 5),
    (60, 14),
    (62, 26),
    (63, 37),
    (60, 38),
    (60, 55),
    (60, 72),
  ]),
  weight: true,
);

final shoulderPressMotion = Motion(
  Pose.of([
    (60, 5),
    (60, 14),
    (68, 23),
    (68, 12),
    (60, 38),
    (60, 55),
    (60, 72),
  ]),
  Pose.of([(60, 5), (60, 14), (64, 3), (63, -8), (60, 38), (60, 55), (60, 72)]),
  weight: true,
);

final bicepsCurlMotion = Motion(
  Pose.of([
    (60, 5),
    (60, 14),
    (62, 26),
    (64, 38),
    (60, 38),
    (60, 55),
    (60, 72),
  ]),
  Pose.of([
    (60, 5),
    (60, 14),
    (62, 26),
    (71, 18),
    (60, 38),
    (60, 55),
    (60, 72),
  ]),
  weight: true,
);

final pullUpMotion = Motion(
  Pose.of([
    (60, 13),
    (60, 22),
    (53, 11),
    (50, 0),
    (60, 45),
    (58, 57),
    (58, 70),
    (67, 11),
    (70, 0),
    (62, 57),
    (62, 70),
  ]),
  Pose.of([
    (60, -3),
    (60, 8),
    (46, 13),
    (50, 0),
    (60, 31),
    (58, 44),
    (58, 56),
    (74, 13),
    (70, 0),
    (62, 44),
    (62, 56),
  ]),
  front: true,
  lines: [(Offset(40, 0), Offset(80, 0))],
);
