import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/form_sheet.dart';
import '../../../../widgets/number_field.dart';

/// Confirms how long the session took before it is saved.
class FinishForm extends StatefulWidget {
  const FinishForm({
    required this.minutes,
    required this.hasWeight,
    required this.onSave,
    super.key,
  });

  /// What the timer measured.
  final int minutes;
  final bool hasWeight;
  final Future<void> Function(int minutes) onSave;

  @override
  State<FinishForm> createState() => _FinishFormState();
}

class _FinishFormState extends State<FinishForm> {
  late final _minutes = TextEditingController(text: '${widget.minutes}');

  @override
  void dispose() {
    _minutes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FormSheet(
      title: l10n.sessionSaveTitle,
      onSubmit: () => widget.onSave(int.parse(_minutes.text)),
      children: [
        NumberField(
          controller: _minutes,
          label: l10n.durationLabel,
          min: 1,
          max: 1440,
        ),
        Text(
          widget.hasWeight ? l10n.sessionEstimate : l10n.sessionNoWeight,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
