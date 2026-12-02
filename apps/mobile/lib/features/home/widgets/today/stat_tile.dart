import 'package:flutter/material.dart';

/// One figure behind the big number. Must sit in a [Row].
class StatTile extends StatelessWidget {
  const StatTile({
    required this.label,
    required this.value,
    this.dot,
    super.key,
  });

  final String label;
  final String value;

  /// Colour of the measure, when it has one.
  final Color? dot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dot = this.dot;

    return Expanded(
      child: Semantics(
        container: true,
        excludeSemantics: true,
        label: '$label: $value',
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // One line each, however large the text is.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5,
                  children: [
                    if (dot != null)
                      CircleAvatar(radius: 4, backgroundColor: dot),
                    Text(
                      label,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
