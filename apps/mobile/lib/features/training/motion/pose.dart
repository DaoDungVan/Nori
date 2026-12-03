import 'dart:ui';

/// A body at one end of a movement, in a box 120 wide with the floor at y 72.
/// Limbs on the far side are only given where they move on their own.
class Pose {
  const Pose({
    required this.head,
    required this.shoulder,
    required this.elbow,
    required this.hand,
    required this.hip,
    required this.knee,
    required this.foot,
    this.farElbow,
    this.farHand,
    this.farKnee,
    this.farFoot,
  });

  /// Head, shoulder, elbow, hand, hip, knee, foot, then the far elbow, hand,
  /// knee and foot when they are drawn on their own.
  factory Pose.of(List<(double, double)> p) {
    Offset at(int i) => Offset(p[i].$1, p[i].$2);
    final far = p.length > 7;
    return Pose(
      head: at(0),
      shoulder: at(1),
      elbow: at(2),
      hand: at(3),
      hip: at(4),
      knee: at(5),
      foot: at(6),
      farElbow: far ? at(7) : null,
      farHand: far ? at(8) : null,
      farKnee: far ? at(9) : null,
      farFoot: far ? at(10) : null,
    );
  }

  final Offset head, shoulder, elbow, hand, hip, knee, foot;
  final Offset? farElbow, farHand, farKnee, farFoot;

  /// The same body with the other side forward.
  Pose swapped() => Pose(
    head: head,
    shoulder: shoulder,
    elbow: farElbow ?? elbow,
    hand: farHand ?? hand,
    hip: hip,
    knee: farKnee ?? knee,
    foot: farFoot ?? foot,
    farElbow: elbow,
    farHand: hand,
    farKnee: knee,
    farFoot: foot,
  );

  static Pose lerp(Pose a, Pose b, double t) {
    Offset at(Offset from, Offset to) => Offset.lerp(from, to, t)!;
    return Pose(
      head: at(a.head, b.head),
      shoulder: at(a.shoulder, b.shoulder),
      elbow: at(a.elbow, b.elbow),
      hand: at(a.hand, b.hand),
      hip: at(a.hip, b.hip),
      knee: at(a.knee, b.knee),
      foot: at(a.foot, b.foot),
      farElbow: Offset.lerp(a.farElbow, b.farElbow, t),
      farHand: Offset.lerp(a.farHand, b.farHand, t),
      farKnee: Offset.lerp(a.farKnee, b.farKnee, t),
      farFoot: Offset.lerp(a.farFoot, b.farFoot, t),
    );
  }
}

/// The two ends of one repetition, and what is drawn around the body.
class Motion {
  const Motion(
    this.start,
    this.end, {
    this.via,
    this.wallAt,
    this.front = false,
    this.lines = const [],
    this.rings = const [],
    this.weight = false,
    this.plate = false,
    this.racket = false,
    this.cableFrom,
    this.ball,
    this.rope,
  });

  final Pose start;
  final Pose end;

  /// A position passed through half way, when a straight line would be wrong.
  final Pose? via;

  /// Where a wall stands, for a movement done against one.
  final double? wallAt;

  /// Seen from the front, so neither side is further away.
  final bool front;

  /// Fixed equipment: bars, benches, steps, water.
  final List<(Offset, Offset)> lines;

  /// Wheels, as centre and radius.
  final List<(Offset, double)> rings;

  /// A weight held in the hand.
  final bool weight;

  /// A platform that the feet push.
  final bool plate;

  final bool racket;

  /// A cable from this point to the hand.
  final Offset? cableFrom;

  /// A ball, from where it is at the start to where it is at the end.
  final (Offset, Offset)? ball;

  /// A skipping rope: how low its curve is pulled at the start and the end.
  final (double, double)? rope;

  Pose at(double t) {
    final middle = via;
    if (middle == null) return Pose.lerp(start, end, t);
    return t < 0.5
        ? Pose.lerp(start, middle, t * 2)
        : Pose.lerp(middle, end, t * 2 - 1);
  }
}
