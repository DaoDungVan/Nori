import 'dart:ui';

import '../pose.dart';

const squatMotion = Motion(
  Pose(
    head: Offset(60, 5),
    shoulder: Offset(60, 14),
    elbow: Offset(63, 26),
    hand: Offset(65, 37),
    hip: Offset(60, 38),
    knee: Offset(60, 55),
    foot: Offset(60, 72),
  ),
  Pose(
    head: Offset(76, 31),
    shoulder: Offset(70, 39),
    elbow: Offset(82, 41),
    hand: Offset(94, 41),
    hip: Offset(54, 57),
    knee: Offset(70, 58),
    foot: Offset(60, 72),
  ),
);

const lungeMotion = Motion(
  Pose(
    head: Offset(60, 5),
    shoulder: Offset(60, 14),
    elbow: Offset(62, 26),
    hand: Offset(63, 37),
    hip: Offset(60, 38),
    knee: Offset(61, 55),
    foot: Offset(63, 72),
    farKnee: Offset(58, 55),
    farFoot: Offset(56, 72),
  ),
  Pose(
    head: Offset(62, 19),
    shoulder: Offset(62, 28),
    elbow: Offset(64, 40),
    hand: Offset(65, 51),
    hip: Offset(62, 52),
    knee: Offset(78, 55),
    foot: Offset(78, 72),
    farKnee: Offset(55, 68),
    farFoot: Offset(39, 71),
  ),
);

/// Seen from the front.
const jumpingJackMotion = Motion(
  Pose(
    head: Offset(60, 10),
    shoulder: Offset(60, 19),
    elbow: Offset(51, 29),
    hand: Offset(49, 40),
    hip: Offset(60, 42),
    knee: Offset(57, 57),
    foot: Offset(56, 72),
    farElbow: Offset(69, 29),
    farHand: Offset(71, 40),
    farKnee: Offset(63, 57),
    farFoot: Offset(64, 72),
  ),
  Pose(
    head: Offset(60, 10),
    shoulder: Offset(60, 19),
    elbow: Offset(47, 11),
    hand: Offset(55, 0),
    hip: Offset(60, 42),
    knee: Offset(51, 57),
    foot: Offset(43, 72),
    farElbow: Offset(73, 11),
    farHand: Offset(65, 0),
    farKnee: Offset(69, 57),
    farFoot: Offset(77, 72),
  ),
  front: true,
);
