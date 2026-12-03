import 'package:flutter/material.dart';

import 'figure_painter.dart';
import 'pose.dart';

/// A figure going back and forth between the ends of a movement. With reduced
/// motion it stands at the far end, with the start drawn faintly behind.
class MotionFigure extends StatefulWidget {
  const MotionFigure({
    required this.motion,
    required this.label,
    this.height = 180,
    super.key,
  });

  final Motion motion;
  final String label;
  final double height;

  @override
  State<MotionFigure> createState() => _MotionFigureState();
}

class _MotionFigureState extends State<MotionFigure>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 1;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: widget.label,
      child: SizedBox(
        height: widget.height,
        child: CustomPaint(
          size: Size.infinite,
          painter: FigurePainter(
            motion: widget.motion,
            t: CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
            ghost: MediaQuery.disableAnimationsOf(context),
            body: colors.primary,
            ground: colors.outlineVariant,
          ),
        ),
      ),
    );
  }
}
