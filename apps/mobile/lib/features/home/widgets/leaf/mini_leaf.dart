import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../../../../theme/leaf_colors.dart';
import 'leaf_scene.dart';
import 'leaf_shape.dart';
import 'water_painting.dart';

/// A small leaf holding water. Tap or swipe it and the water answers.
class MiniLeaf extends StatefulWidget {
  const MiniLeaf({
    required this.level,
    required this.tone,
    this.onTap,
    super.key,
  });

  static const height = 92.0;

  /// 0 is empty, 1 is full.
  final double level;
  final LeafTone tone;
  final VoidCallback? onTap;

  @override
  State<MiniLeaf> createState() => _MiniLeafState();
}

class _MiniLeafState extends State<MiniLeaf>
    with SingleTickerProviderStateMixin {
  late final _scene = LeafScene(targetLevel: widget.level);
  late final Ticker _ticker = createTicker(_onTick);
  Duration _last = Duration.zero;
  bool _still = false;

  void _onTick(Duration elapsed) {
    _scene.advance((elapsed - _last).inMicroseconds / 1e6);
    _last = elapsed;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    if (_still) {
      _ticker.stop();
      _scene.settle();
    } else if (!_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    }
  }

  @override
  void didUpdateWidget(MiniLeaf old) {
    super.didUpdateWidget(old);
    _scene.retarget(widget.level);
    if (_still) _scene.settle();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _scene.dispose();
    super.dispose();
  }

  /// `at` runs from 0 to 1 across the leaf.
  void _touch(double at, double force) {
    if (!_still) _scene.surface.push(at, force);
  }

  @override
  Widget build(BuildContext context) {
    final width =
        MiniLeaf.height * LeafShape.stage.width / LeafShape.stage.height;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (details) {
        HapticFeedback.lightImpact();
        _touch(details.localPosition.dx / width, 22);
        widget.onTap?.call();
      },
      // Horizontal only, so that the page still scrolls vertically.
      onHorizontalDragUpdate: (details) => _touch(
        details.localPosition.dx / width,
        details.delta.dx.abs().clamp(0, 12).toDouble(),
      ),
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(width, MiniLeaf.height),
          painter: _LeafPainter(
            scene: _scene,
            tone: widget.tone,
            outline: LeafColors.of(context).outline,
          ),
        ),
      ),
    );
  }
}

class _LeafPainter extends CustomPainter {
  _LeafPainter({required this.scene, required this.tone, required this.outline})
    : super(repaint: scene);

  final LeafScene scene;
  final LeafTone tone;
  final Color outline;

  @override
  void paint(Canvas canvas, Size size) {
    const stage = LeafShape.stage;
    canvas
      ..scale(size.width / stage.width, size.height / stage.height)
      ..translate(-stage.left, -stage.top)
      ..save()
      ..clipPath(LeafShape.path)
      ..drawPath(LeafShape.path, Paint()..color = tone.empty);
    if (scene.level > 0.004) WaterPainting(scene, tone).paint(canvas);
    canvas
      ..restore()
      ..drawPath(
        LeafShape.path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = 30
          ..color = outline,
      );
  }

  @override
  bool shouldRepaint(_LeafPainter old) =>
      old.scene != scene || old.tone != tone || old.outline != outline;
}
