import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/soft_card.dart';
import '../models/exercise.dart';
import '../muscle_labels.dart';
import 'body_painter.dart';
import 'body_shapes.dart';

/// Front and back of the body. Lit muscles breathe slowly.
class BodyFigure extends StatefulWidget {
  const BodyFigure({required this.trained, this.caption, super.key});

  final Set<MuscleGroup> trained;

  /// Replaces the line about what was trained today.
  final String? caption;

  @override
  State<BodyFigure> createState() => _BodyFigureState();
}

class _BodyFigureState extends State<BodyFigure>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
    value: 1,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _breath
        ..stop()
        ..value = 1;
    } else if (!_breath.isAnimating) {
      _breath.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  Widget _side(
    BuildContext context, {
    required bool front,
    required String label,
  }) {
    final theme = Theme.of(context);

    return Column(
      children: [
        AnimatedBuilder(
          animation: _breath,
          builder: (context, _) => CustomPaint(
            size: BodyShapes.size * 1.35,
            painter: BodyPainter(
              front: front,
              trained: widget.trained,
              glow: 0.6 + 0.4 * Curves.easeInOut.transform(_breath.value),
              colors: theme.colorScheme,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final groups = [
      for (final group in MuscleGroup.values)
        if (widget.trained.contains(group)) muscleLabel(l10n, group),
    ];

    return Column(
      children: [
        // The card keeps the pale silhouette readable on the paper background.
        SizedBox(
          width: double.infinity,
          child: SoftCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: ExcludeSemantics(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    spacing: 24,
                    children: [
                      _side(context, front: true, label: l10n.bodyFront),
                      _side(context, front: false, label: l10n.bodyBack),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.caption ??
              (groups.isEmpty
                  ? l10n.trainedNone
                  : l10n.trainedToday(groups.join(', '))),
          textAlign: TextAlign.center,
        ),
        Text(
          l10n.bodyNote,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
