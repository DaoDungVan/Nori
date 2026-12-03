import 'dart:ui';

import '../pose.dart';

// Gym machines and the bench.
// Points are in the order of Pose.of.

final latPulldownMotion = Motion(
  Pose.of([
    (51, 19),
    (50, 29),
    (57, 19),
    (63, 9),
    (50, 52),
    (68, 52),
    (68, 72),
  ]),
  Pose.of([
    (51, 19),
    (50, 29),
    (47, 41),
    (58, 33),
    (50, 52),
    (68, 52),
    (68, 72),
  ]),
  lines: [(Offset(40, 56), Offset(60, 56)), (Offset(50, 56), Offset(50, 74))],
  cableFrom: Offset(68, -6),
);

final seatedRowMotion = Motion(
  Pose.of([
    (55, 26),
    (52, 35),
    (64, 38),
    (76, 40),
    (46, 58),
    (64, 50),
    (80, 62),
  ]),
  Pose.of([
    (43, 25),
    (44, 35),
    (34, 46),
    (46, 48),
    (46, 58),
    (64, 50),
    (80, 62),
  ]),
  lines: [
    (Offset(34, 63), Offset(58, 63)),
    (Offset(46, 63), Offset(46, 74)),
    (Offset(84, 52), Offset(82, 72)),
  ],
  cableFrom: Offset(106, 50),
);

final legPressMotion = Motion(
  Pose.of([
    (27, 34),
    (33, 42),
    (38, 54),
    (46, 60),
    (48, 62),
    (58, 46),
    (70, 56),
  ]),
  Pose.of([
    (27, 34),
    (33, 42),
    (38, 54),
    (46, 60),
    (48, 62),
    (64, 54),
    (80, 46),
  ]),
  lines: [
    (Offset(24, 40), Offset(44, 66)),
    (Offset(44, 66), Offset(56, 66)),
    (Offset(40, 66), Offset(40, 74)),
  ],
  plate: true,
);

final benchPressMotion = Motion(
  Pose.of([
    (30, 52),
    (40, 54),
    (40, 42),
    (40, 30),
    (62, 54),
    (76, 58),
    (80, 72),
  ]),
  Pose.of([
    (30, 52),
    (40, 54),
    (52, 50),
    (40, 45),
    (62, 54),
    (76, 58),
    (80, 72),
  ]),
  lines: [
    (Offset(26, 60), Offset(68, 60)),
    (Offset(30, 60), Offset(30, 74)),
    (Offset(64, 60), Offset(64, 74)),
  ],
  weight: true,
);
