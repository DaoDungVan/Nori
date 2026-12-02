import 'package:flutter/material.dart';

/// A question where any number of answers may be picked.
class MultiChips<T> extends StatelessWidget {
  const MultiChips({
    required this.label,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.error,
    super.key,
  });

  final String label;

  /// Value to the text shown for it, in order.
  final Map<T, String> options;
  final Set<T> selected;
  final void Function(T value, bool picked) onChanged;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(label),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final MapEntry(:key, :value) in options.entries)
              FilterChip(
                label: Text(value),
                selected: selected.contains(key),
                onSelected: (picked) => onChanged(key, picked),
              ),
          ],
        ),
        if (error case final error?)
          Semantics(
            liveRegion: true,
            child: Text(
              error,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }
}
