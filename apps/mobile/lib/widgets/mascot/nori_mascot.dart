import 'package:flutter/material.dart';

import 'mascot_painter.dart';
import 'mascot_pose.dart';

/// The animated Nori leaf: floats, breathes, blinks and waves; jumps when
/// tapped. Stays still when the system asks to reduce motion.
class NoriMascot extends StatefulWidget {
  const NoriMascot({
    required this.label,
    this.size = 200,
    this.greeting = false,
    super.key,
  });

  /// Read by screen readers.
  final String label;
  final double size;

  /// Holds a hand up and waves it all the time.
  final bool greeting;

  @override
  State<NoriMascot> createState() => _NoriMascotState();
}

class _NoriMascotState extends State<NoriMascot> with TickerProviderStateMixin {
  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  late final AnimationController _hop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _idle
        ..stop()
        ..value = 0;
      _hop
        ..stop()
        ..value = 0;
    } else if (!_idle.isAnimating) {
      _idle.repeat();
    }
  }

  @override
  void dispose() {
    _idle.dispose();
    _hop.dispose();
    super.dispose();
  }

  void _jump() {
    if (!MediaQuery.disableAnimationsOf(context)) _hop.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      label: widget.label,
      image: true,
      child: GestureDetector(
        onTap: _jump,
        child: AnimatedBuilder(
          animation: Listenable.merge([_idle, _hop]),
          builder: (context, _) => CustomPaint(
            size: Size.square(widget.size),
            painter: MascotPainter(
              still
                  ? MascotPose(raised: widget.greeting)
                  : MascotPose.at(
                      _idle.value,
                      hop: _hop.value,
                      greeting: widget.greeting,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
