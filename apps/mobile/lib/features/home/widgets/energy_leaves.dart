import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../theme/leaf_colors.dart';
import '../../../widgets/display_text.dart';
import '../../../widgets/motion/counting_number.dart';
import '../../../widgets/soft_card.dart';
import '../../exercise/models/exercise.dart';
import 'leaf/mini_leaf.dart';

/// Three small leaves: energy left, energy eaten and muscle groups trained.
class EnergyLeaves extends StatelessWidget {
  const EnergyLeaves({
    required this.eaten,
    required this.burned,
    required this.target,
    required this.trained,
    required this.onShowBody,
    super.key,
  });

  final int eaten;
  final int burned;

  /// Null when the user has not set one.
  final int? target;
  final int trained;
  final VoidCallback onShowBody;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tones = LeafColors.of(context);
    final target = this.target;
    final left = target == null ? null : target + burned - eaten;
    final groups = MuscleGroup.values.length;

    return SoftCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 18, 8, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Metric(
              tone: tones.remaining,
              level: left == null || left <= 0 ? 0 : left / (target! + burned),
              value: left?.abs(),
              format: formatNumber,
              caption: switch (left) {
                null => l10n.noGoalCaption,
                < 0 => l10n.kcalOver,
                _ => l10n.kcalLeft,
              },
            ),
            _Metric(
              tone: tones.eating,
              level: target == null ? 0 : (eaten / target).clamp(0, 1),
              value: eaten,
              format: formatNumber,
              caption: l10n.kcalEaten,
            ),
            _Metric(
              tone: tones.training,
              level: trained / groups,
              value: trained,
              format: (value) => '$value/$groups',
              caption: l10n.muscleStat,
              onTap: onShowBody,
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.tone,
    required this.level,
    required this.value,
    required this.format,
    required this.caption,
    this.onTap,
  });

  final LeafTone tone;
  final double level;

  /// Null shows a dash.
  final int? value;
  final String Function(int) format;
  final String caption;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = this.value;
    final style = theme.textTheme.titleLarge?.copyWith(
      color: tone.text,
      fontWeight: FontWeight.w800,
    );

    return Expanded(
      child: Semantics(
        container: true,
        excludeSemantics: true,
        button: onTap != null,
        onTap: onTap,
        label: '${value == null ? '' : '${format(value)} '}$caption',
        child: Column(
          children: [
            MiniLeaf(level: level, tone: tone, onTap: onTap),
            const SizedBox(height: 8),
            // One line however large the text is.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: value == null
                  ? Text('—', style: style)
                  : CountingNumber(value: value, format: format, style: style),
            ),
            Text(
              caption,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
