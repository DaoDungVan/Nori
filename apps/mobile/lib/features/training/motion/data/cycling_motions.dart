import 'dart:ui';

import '../pose.dart';

// Bikes and trainers.
// Points are in the order of Pose.of.

final cycleMotion = Motion(
  Pose.of([
    (74, 16),
    (68, 24),
    (78, 33),
    (84, 40),
    (50, 40),
    (63, 51),
    (60, 68),
    (78, 33),
    (84, 40),
    (67, 36),
    (60, 52),
  ]),
  Pose.of([
    (74, 16),
    (68, 24),
    (78, 33),
    (84, 40),
    (50, 40),
    (67, 36),
    (60, 52),
    (78, 33),
    (84, 40),
    (63, 51),
    (60, 68),
  ]),
  lines: [
    (Offset(32, 60), Offset(60, 60)),
    (Offset(60, 60), Offset(50, 42)),
    (Offset(50, 42), Offset(82, 42)),
    (Offset(82, 42), Offset(60, 60)),
    (Offset(82, 42), Offset(90, 60)),
    (Offset(82, 42), Offset(84, 38)),
  ],
  rings: [(Offset(32, 60), 14), (Offset(90, 60), 14), (Offset(60, 60), 8)],
);

final bikeMotion = Motion(
  Pose.of([
    (74, 16),
    (68, 24),
    (78, 33),
    (84, 40),
    (50, 40),
    (63, 51),
    (60, 68),
    (78, 33),
    (84, 40),
    (67, 36),
    (60, 52),
  ]),
  Pose.of([
    (74, 16),
    (68, 24),
    (78, 33),
    (84, 40),
    (50, 40),
    (67, 36),
    (60, 52),
    (78, 33),
    (84, 40),
    (63, 51),
    (60, 68),
  ]),
  lines: [
    (Offset(50, 42), Offset(60, 60)),
    (Offset(84, 40), Offset(86, 62)),
    (Offset(44, 74), Offset(100, 74)),
    (Offset(60, 60), Offset(60, 74)),
  ],
  rings: [(Offset(60, 60), 8), (Offset(86, 62), 12)],
);

final ellipticalMotion = Motion(
  Pose.of([
    (64, 6),
    (62, 15),
    (66, 28),
    (76, 28),
    (60, 38),
    (68, 52),
    (74, 66),
    (70, 26),
    (84, 22),
    (55, 54),
    (48, 68),
  ]),
  Pose.of([
    (64, 6),
    (62, 15),
    (70, 26),
    (84, 22),
    (60, 38),
    (55, 54),
    (48, 68),
    (66, 28),
    (76, 28),
    (68, 52),
    (74, 66),
  ]),
  lines: [
    (Offset(40, 74), Offset(102, 74)),
    (Offset(76, 28), Offset(82, 74)),
    (Offset(84, 22), Offset(90, 63)),
  ],
  rings: [(Offset(92, 63), 10)],
);

final rowerMotion = Motion(
  Pose.of([
    (70, 27),
    (68, 36),
    (78, 45),
    (88, 49),
    (66, 60),
    (72, 44),
    (84, 62),
  ]),
  Pose.of([
    (42, 29),
    (44, 38),
    (38, 52),
    (52, 50),
    (52, 60),
    (68, 55),
    (84, 62),
  ]),
  lines: [(Offset(20, 66), Offset(100, 66)), (Offset(86, 56), Offset(84, 70))],
  rings: [(Offset(102, 56), 9)],
  cableFrom: Offset(100, 54),
);
