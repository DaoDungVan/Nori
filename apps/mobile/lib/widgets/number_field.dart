import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';

/// A whole number between `min` and `max`. The limits mirror packages/shared.
class NumberField extends StatelessWidget {
  const NumberField({
    required this.controller,
    required this.label,
    required this.min,
    required this.max,
    this.optional = false,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final int min;
  final int max;
  final bool optional;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label, errorMaxLines: 2),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textInputAction: TextInputAction.next,
      validator: (text) {
        if (optional && (text ?? '').isEmpty) return null;
        final value = int.tryParse(text ?? '');
        return value == null || value < min || value > max
            ? l10n.numberRange(min, max)
            : null;
      },
    );
  }
}
