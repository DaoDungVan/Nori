import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/display_text.dart';

/// Runs a change made straight from a card and says so when it fails.
Future<void> runChange(
  BuildContext context,
  Future<void> Function() change,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  try {
    await change();
  } on ApiException catch (exception) {
    messenger.showSnackBar(
      SnackBar(content: Text(apiErrorText(l10n, exception.error))),
    );
  }
}

/// Removing always asks first.
Future<void> confirmAndRun(
  BuildContext context, {
  required String name,
  required Future<void> Function() change,
}) async {
  final l10n = AppLocalizations.of(context);
  final agreed = await confirm(
    context,
    question: l10n.deleteQuestion(name),
    action: l10n.delete,
  );
  if (agreed && context.mounted) await runChange(context, change);
}
