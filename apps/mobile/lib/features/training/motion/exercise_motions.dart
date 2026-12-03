import 'data/core_motions.dart';
import 'data/cycling_motions.dart';
import 'data/floor_motions.dart';
import 'data/gait_motions.dart';
import 'data/gym_motions.dart';
import 'data/lifting_motions.dart';
import 'data/sport_motions.dart';
import 'data/standing_motions.dart';
import 'pose.dart';

export 'pose.dart';

/// Simple drawings by exercise id, not a coach's reference.
final exerciseMotions = <int, Motion>{
  1: walkMotion,
  2: runMotion,
  3: cycleMotion,
  4: swimMotion,
  5: marchMotion,
  6: jumpRopeMotion,
  7: stairsMotion,
  8: runMotion,
  9: bikeMotion,
  10: pushUpMotion,
  11: kneePushUpMotion,
  12: squatMotion,
  13: bridgeMotion,
  14: plankMotion,
  15: lungeMotion,
  16: crunchMotion,
  17: birdDogMotion,
  18: supermanMotion,
  19: chairDipMotion,
  20: wallPushUpMotion,
  // A side view cannot show where the hands are.
  22: pushUpMotion,
  23: burpeeMotion,
  24: climberMotion,
  25: jumpingJackMotion,
  26: pullUpMotion,
  30: benchPressMotion,
  31: latPulldownMotion,
  32: seatedRowMotion,
  33: legPressMotion,
  34: deadliftMotion,
  35: shoulderPressMotion,
  36: bicepsCurlMotion,
  50: badmintonMotion,
  51: footballMotion,
  52: basketballMotion,
  53: yogaMotion,
  60: ellipticalMotion,
  61: rowerMotion,
  62: runMotion,
};
