import 'package:flutter/material.dart';

import 'record_sheet.dart';
import 'soft_card.dart';

/// Meals or workouts under a title; tapping one shows its details.
class RecordList extends StatelessWidget {
  const RecordList({required this.title, required this.records, super.key});

  final String title;
  final List<DayRecord> records;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        SoftCard(
          child: Column(
            children: [
              for (final (index, record) in records.indexed) ...[
                if (index > 0)
                  const Divider(height: 1, indent: 72, endIndent: 16),
                RecordRow(key: ValueKey(record.id), record: record),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// One record in a list; tapping it shows its details.
class RecordRow extends StatelessWidget {
  const RecordRow({required this.record, super.key});

  final DayRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final strong = theme.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final time = TimeOfDay.fromDateTime(record.time.toLocal()).format(context);

    return MergeSemantics(
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: () => showRecordSheet(context, record),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: LayoutBuilder(
              builder: (context, row) => Row(
                spacing: 12,
                children: [
                  record.picture ?? RecordIcon(record: record),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: [
                        Text(record.name, style: strong),
                        Text(record.kind, style: muted),
                      ],
                    ),
                  ),
                  // Capped by the row, which may be one of two columns, so
                  // that large text leaves room for the name.
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: row.maxWidth * 0.32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      spacing: 2,
                      children: [
                        Text(
                          record.value,
                          style: strong,
                          textAlign: TextAlign.end,
                        ),
                        Text(time, style: muted),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
