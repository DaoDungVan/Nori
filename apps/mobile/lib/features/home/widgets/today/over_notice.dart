import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/leaf_colors.dart';
import '../../../../widgets/display_text.dart';
import '../../../nutrition/over_target.dart';

String _title(AppLocalizations l10n, OverLevel level) => switch (level) {
  OverLevel.high => l10n.overHighTitle,
  OverLevel.clear => l10n.overClearTitle,
  _ => l10n.overSlightTitle,
};

/// States the fact and, further over, what to do. Never blames, and never
/// suggests making up for it by eating less or training more.
String _body(AppLocalizations l10n, OverLevel level, int over) => [
  l10n.overAmount(formatNumber(over)),
  if (level == OverLevel.clear) l10n.overClearAdvice,
  if (level == OverLevel.high) l10n.overHighAdvice,
].join(' ');

/// The reminder under the big number, stronger the further over the day is.
class OverNotice extends StatelessWidget {
  const OverNotice({required this.level, required this.over, super.key});

  final OverLevel level;
  final int over;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tone = LeafColors.of(context).eating;
    final high = level == OverLevel.high;
    final ink = high ? theme.colorScheme.surface : tone.text;

    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: high ? tone.text : tone.empty,
          borderRadius: BorderRadius.circular(16),
          border: level == OverLevel.clear
              ? Border.all(color: tone.fill, width: 2)
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Icon(
              level == OverLevel.slight
                  ? Icons.info_outline
                  : Icons.warning_amber_rounded,
              color: ink,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    _title(l10n, level),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    _body(l10n, level, over),
                    style: theme.textTheme.bodySmall?.copyWith(color: ink),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Interrupts once, when a change has just taken today to the highest step.
Future<void> showOverDialog(BuildContext context, int over) {
  final l10n = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded),
      title: Text(_title(l10n, OverLevel.high), textAlign: TextAlign.center),
      // Short lines, also in a wide window.
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          child: Text(
            _body(l10n, OverLevel.high, over),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.understood),
        ),
      ],
    ),
  );
}
