import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

/// Chips of which one has to be picked.
class ChoiceField<T> extends StatelessWidget {
  const ChoiceField({
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final Map<T, String> options;
  final T? value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FormField<T>(
      validator: (_) => value == null ? l10n.bodyChooseOne : null,
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(label),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final MapEntry(:key, value: text) in options.entries)
                ChoiceChip(
                  label: Text(text),
                  selected: value == key,
                  onSelected: (_) {
                    field.didChange(key);
                    onChanged(key);
                  },
                ),
            ],
          ),
          if (field.errorText case final error?)
            Text(
              error,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
    );
  }
}
