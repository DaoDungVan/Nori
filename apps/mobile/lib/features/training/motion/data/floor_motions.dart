import 'dart:ui';

import '../pose.dart';

const pushUpMotion = Motion(
  Pose(
    head: Offset(88, 45),
    shoulder: Offset(79, 48),
    elbow: Offset(80, 60),
    hand: Offset(80, 72),
    hip: Offset(54, 58),
    knee: Offset(38, 64),
    foot: Offset(22, 70),
  ),
  Pose(
    head: Offset(90, 62),
    shoulder: Offset(81, 63),
    elbow: Offset(70, 65),
    hand: Offset(80, 72),
    hip: Offset(56, 66),
    knee: Offset(39, 68),
    foot: Offset(22, 70),
  ),
);

const kneePushUpMotion = Motion(
  Pose(
    head: Offset(86, 46),
    shoulder: Offset(78, 50),
    elbow: Offset(77, 61),
    hand: Offset(79, 72),
    hip: Offset(55, 62),
    knee: Offset(40, 70),
    foot: Offset(25, 61),
  ),
  Pose(
    head: Offset(90, 62),
    shoulder: Offset(81, 63),
    elbow: Offset(69, 65),
    hand: Offset(79, 72),
    hip: Offset(56, 67),
    knee: Offset(40, 70),
    foot: Offset(25, 61),
  ),
);

const bridgeMotion = Motion(
  Pose(
    head: Offset(21, 68),
    shoulder: Offset(30, 70),
    elbow: Offset(42, 72),
    hand: Offset(54, 72),
    hip: Offset(56, 70),
    knee: Offset(67, 57),
    foot: Offset(76, 72),
  ),
  Pose(
    head: Offset(21, 68),
    shoulder: Offset(30, 70),
    elbow: Offset(42, 72),
    hand: Offset(54, 72),
    hip: Offset(54, 60),
    knee: Offset(70, 55),
    foot: Offset(76, 72),
  ),
);

const crunchMotion = Motion(
  Pose(
    head: Offset(21, 68),
    shoulder: Offset(30, 70),
    elbow: Offset(43, 64),
    hand: Offset(33, 65),
    hip: Offset(56, 70),
    knee: Offset(67, 57),
    foot: Offset(76, 72),
  ),
  Pose(
    head: Offset(26, 53),
    shoulder: Offset(33, 58),
    elbow: Offset(46, 59),
    hand: Offset(36, 55),
    hip: Offset(56, 70),
    knee: Offset(67, 57),
    foot: Offset(76, 72),
  ),
);

const wallPushUpMotion = Motion(
  Pose(
    head: Offset(73, 15),
    shoulder: Offset(68, 23),
    elbow: Offset(80, 25),
    hand: Offset(91, 25),
    hip: Offset(54, 44),
    knee: Offset(44, 58),
    foot: Offset(35, 72),
  ),
  Pose(
    head: Offset(85, 22),
    shoulder: Offset(79, 29),
    elbow: Offset(83, 40),
    hand: Offset(91, 25),
    hip: Offset(60, 48),
    knee: Offset(48, 60),
    foot: Offset(35, 72),
  ),
  wallAt: 94,
);
