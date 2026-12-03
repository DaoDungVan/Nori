import 'dart:ui';

import '../pose.dart';

// Each is one step; the other end is the same pose with the sides swapped.

const _walk = Pose(
  head: Offset(61, 8),
  shoulder: Offset(60, 17),
  elbow: Offset(53, 28),
  hand: Offset(50, 39),
  hip: Offset(60, 41),
  knee: Offset(67, 56),
  foot: Offset(73, 72),
  farElbow: Offset(66, 28),
  farHand: Offset(73, 36),
  farKnee: Offset(55, 57),
  farFoot: Offset(46, 71),
);

const _run = Pose(
  head: Offset(66, 9),
  shoulder: Offset(63, 18),
  elbow: Offset(52, 26),
  hand: Offset(56, 37),
  hip: Offset(58, 40),
  knee: Offset(72, 50),
  foot: Offset(71, 66),
  farElbow: Offset(73, 29),
  farHand: Offset(80, 20),
  farKnee: Offset(51, 56),
  farFoot: Offset(37, 61),
);

const _march = Pose(
  head: Offset(60, 8),
  shoulder: Offset(60, 17),
  elbow: Offset(53, 28),
  hand: Offset(52, 39),
  hip: Offset(60, 41),
  knee: Offset(75, 44),
  foot: Offset(73, 60),
  farElbow: Offset(67, 27),
  farHand: Offset(75, 33),
  farKnee: Offset(60, 56),
  farFoot: Offset(60, 72),
);

final walkMotion = Motion(_walk, _walk.swapped());
final runMotion = Motion(_run, _run.swapped());
final marchMotion = Motion(_march, _march.swapped());

final swimMotion = Motion(
  Pose.of([
    (80, 42),
    (70, 46),
    (82, 46),
    (94, 49),
    (46, 48),
    (29, 46),
    (13, 44),
    (62, 57),
    (52, 60),
    (29, 52),
    (14, 57),
  ]),
  Pose.of([
    (80, 42),
    (70, 46),
    (82, 46),
    (94, 49),
    (46, 48),
    (29, 46),
    (13, 44),
    (62, 57),
    (52, 60),
    (29, 52),
    (14, 57),
  ]).swapped(),
  lines: [
    (Offset(8, 53), Offset(24, 50)),
    (Offset(24, 50), Offset(40, 53)),
    (Offset(72, 53), Offset(88, 50)),
    (Offset(88, 50), Offset(112, 53)),
  ],
);

final stairsMotion = Motion(
  Pose.of([
    (60, 6),
    (58, 15),
    (62, 27),
    (64, 38),
    (55, 38),
    (70, 46),
    (68, 62),
    (56, 27),
    (52, 37),
    (52, 55),
    (50, 72),
  ]),
  Pose.of([
    (69, -2),
    (68, 7),
    (72, 19),
    (74, 30),
    (66, 29),
    (82, 36),
    (82, 52),
    (66, 19),
    (62, 29),
    (67, 46),
    (68, 62),
  ]),
  lines: [
    (Offset(60, 75), Offset(60, 65)),
    (Offset(60, 65), Offset(76, 65)),
    (Offset(76, 65), Offset(76, 55)),
    (Offset(76, 55), Offset(100, 55)),
  ],
);
