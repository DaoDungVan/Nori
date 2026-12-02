import 'dart:math' as math;

/// Everything about the mascot that changes between two frames.
class MascotPose {
  const MascotPose({
    this.lift = 0,
    this.breathe = 0,
    this.eyeOpen = 1,
    this.wave = 0,
    this.happy = false,
    this.raised = false,
  });

  /// Pose at [t] (0..1) of the idle loop, with [hop] (0..1) of a tap jump.
  factory MascotPose.at(double t, {double hop = 0, bool greeting = false}) {
    final jumping = hop > 0 && hop < 1;
    final bob = math.sin(t * math.pi * 4);
    return MascotPose(
      lift: bob * 10 + (jumping ? math.sin(hop * math.pi) * 90 : 0),
      breathe: math.sin(t * math.pi * 4 - math.pi / 2) * 0.5 + 0.5,
      eyeOpen: _blink(t),
      // A greeting waves from side to side, ten times a loop.
      wave: greeting
          ? math.sin(t * math.pi * 20)
          : jumping
          ? math.sin(hop * math.pi * 4).abs()
          : _window(t, 0.55, 0.85) * math.sin((t - 0.55) * math.pi * 20).abs(),
      happy: jumping,
      raised: greeting,
    );
  }

  /// Height above the resting position, in logo units (1024 wide).
  final double lift;

  /// 0 = exhaled, 1 = inhaled.
  final double breathe;

  /// 1 = open, 0 = closed.
  final double eyeOpen;

  /// 0 = arm resting, 1 = arm lifted. While greeting, -1 to 1 is the swing.
  final double wave;

  /// Smiling with closed, curved eyes.
  final bool happy;

  /// The hand is held up to say hello.
  final bool raised;

  static double _window(double t, double from, double to) =>
      t >= from && t <= to ? 1 : 0;

  /// Two quick blinks per loop.
  static double _blink(double t) {
    for (final centre in const [0.2, 0.9]) {
      final distance = (t - centre).abs();
      if (distance < 0.03) return distance / 0.03;
    }
    return 1;
  }

  @override
  bool operator ==(Object other) =>
      other is MascotPose &&
      other.lift == lift &&
      other.breathe == breathe &&
      other.eyeOpen == eyeOpen &&
      other.wave == wave &&
      other.happy == happy &&
      other.raised == raised;

  @override
  int get hashCode => Object.hash(lift, breathe, eyeOpen, wave, happy, raised);
}
