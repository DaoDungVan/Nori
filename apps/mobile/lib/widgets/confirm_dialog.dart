import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// True when the user chose the action.
Future<bool> confirm(
  BuildContext context, {
  required String question,
  required String action,
}) async {
  final l10n = AppLocalizations.of(context);
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Text(question, textAlign: TextAlign.center),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(action),
          ),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    ),
  );
  return answer ?? false;
}
