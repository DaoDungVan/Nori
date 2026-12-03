import 'package:flutter/material.dart';

import '../../../theme/leaf_colors.dart';

/// A line to take care over: the reminder colour and a sign, so that it does
/// not rest on colour alone.
class WarningText extends StatelessWidget {
  const WarningText(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final ink = LeafColors.of(context).eating.text;
    final base = style ?? Theme.of(context).textTheme.bodyMedium;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Icon(Icons.warning_amber_rounded, size: 18, color: ink),
        Expanded(
          child: Text(text, style: base?.copyWith(color: ink)),
        ),
      ],
    );
  }
}
