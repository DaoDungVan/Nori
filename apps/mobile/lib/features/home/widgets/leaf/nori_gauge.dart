import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../../../../theme/leaf_colors.dart';
import '../../../nutrition/over_target.dart';
import 'leaf_scene.dart';
import 'nori_gauge_painter.dart';

/// Nori holding water: the level is the number. Tap or swipe and it answers.
class NoriGauge extends StatefulWidget {
  const NoriGauge({
    required this.level,
    this.mood = OverLevel.none,
    this.height = 200,
    super.key,
  });

  /// 0 is empty, 1 is full.
  final double level;

  /// How far over the day is; changes the face.
  final OverLevel mood;
  final double height;

  @override
  State<NoriGauge> createState() => _NoriGaugeState();
}

class _NoriGaugeState extends State<NoriGauge>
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
  void didUpdateWidget(NoriGauge old) {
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
    final width = NoriGaugePainter.widthFor(widget.height);
    final theme = Theme.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (details) {
        HapticFeedback.lightImpact();
        _touch(details.localPosition.dx / width, 22);
      },
      // Horizontal only, so that the page still scrolls vertically.
      onHorizontalDragUpdate: (details) => _touch(
        details.localPosition.dx / width,
        details.delta.dx.abs().clamp(0, 12).toDouble(),
      ),
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(width, widget.height),
          painter: NoriGaugePainter(
            scene: _scene,
            tone: LeafColors.of(context).remaining,
            outline: LeafColors.of(context).outline,
            dark: theme.brightness == Brightness.dark,
            mood: widget.mood,
          ),
        ),
      ),
    );
  }
}
