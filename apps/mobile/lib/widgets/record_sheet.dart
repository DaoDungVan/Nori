import 'package:flutter/material.dart';

import '../api/api_client.dart';
import '../l10n/app_localizations.dart';
import '../theme/leaf_colors.dart';
import 'confirm_dialog.dart';
import 'display_text.dart';
import 'form_sheet.dart';

/// One meal or workout, as listed in the day and shown in detail.
typedef DayRecord = ({
  String id,
  DateTime time,
  IconData icon,
  LeafTone tone,
  String name,
  String kind,
  String value,
  List<(String, String)> details,
  Widget form,
  Future<void> Function() delete,

  /// Stands in place of the icon, such as the photo of a meal.
  Widget? picture,
});

enum _Choice { edit, delete }

/// Shows a record, then edits or deletes it if the user asks.
Future<void> showRecordSheet(BuildContext context, DayRecord record) async {
  // The row may be rebuilt elsewhere while the sheet is open, for example when
  // the window is resized or turned, so what follows hangs on the navigator.
  final navigator = Navigator.of(context);
  final choice = await showModalBottomSheet<_Choice>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => _Details(record: record),
  );
  if (choice == null || !navigator.mounted) return;
  switch (choice) {
    case _Choice.edit:
      await showFormSheet(navigator.context, record.form);
    case _Choice.delete:
      await confirmDelete(navigator.context, record.name, record.delete);
  }
}

/// Asks first, then deletes and explains a failure.
Future<void> confirmDelete(
  BuildContext context,
  String title,
  Future<void> Function() onDelete,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final agreed = await confirm(
    context,
    question: l10n.deleteQuestion(title),
    action: l10n.delete,
  );
  if (!agreed) return;
  try {
    await onDelete();
  } on ApiException catch (exception) {
    messenger.showSnackBar(
      SnackBar(content: Text(apiErrorText(l10n, exception.error))),
    );
  }
}

/// The icon of a record on a square of its colour.
class RecordIcon extends StatelessWidget {
  const RecordIcon({required this.record, super.key});

  final DayRecord record;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: record.tone.empty,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(record.icon, size: 22, color: record.tone.text),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.record});

  final DayRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 12,
            children: [
              record.picture ?? RecordIcon(record: record),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(record.name, style: theme.textTheme.titleLarge),
                    Text(record.kind, style: muted),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final (label, value) in record.details) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16,
                children: [
                  Expanded(child: Text(label, style: muted)),
                  Expanded(
                    child: Text(
                      value,
                      textAlign: TextAlign.end,
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, _Choice.edit),
            icon: const Icon(Icons.edit_outlined),
            label: Text(l10n.edit),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => Navigator.pop(context, _Choice.delete),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
            ),
            icon: const Icon(Icons.delete_outline),
            label: Text(l10n.delete),
          ),
        ],
      ),
    );
  }
}
