import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/choice_field.dart';
import '../models/body_profile.dart';

/// A job typed by the user and placed on a level by the model. The levels are
/// offered only when that does not work, or to change its answer.
class OtherJobField extends StatefulWidget {
  const OtherJobField({
    required this.levels,
    required this.level,
    required this.guess,
    required this.birthYear,
    required this.onLevel,
    super.key,
  });

  final Map<ActivityLevel, String> levels;
  final ActivityLevel? level;
  final Future<ActivityLevel?> Function(String text, int birthYear) guess;
  final int? Function() birthYear;
  final ValueChanged<ActivityLevel?> onLevel;

  @override
  State<OtherJobField> createState() => _OtherJobFieldState();
}

class _OtherJobFieldState extends State<OtherJobField> {
  final _text = TextEditingController();
  bool _busy = false;
  bool _choosing = false;
  String? _message;

  Future<void> _ask() async {
    final l10n = AppLocalizations.of(context);
    final text = _text.text.trim();
    if (_busy || text.length < 2) return;
    final year = widget.birthYear();
    if (year == null) {
      setState(() => _message = l10n.jobTextYear);
      return;
    }
    setState(() {
      _busy = true;
      _message = null;
    });
    ActivityLevel? level;
    try {
      level = await widget.guess(text, year);
    } on ApiException {
      // Shown the same way as a description it could not place.
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _choosing = level == null;
      _message = level == null ? l10n.jobTextFailed : null;
    });
    widget.onLevel(level);
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final level = widget.level;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        TextFormField(
          controller: _text,
          decoration: InputDecoration(
            labelText: l10n.jobTextLabel,
            hintText: l10n.jobTextHint,
            counterText: '',
          ),
          maxLength: 100,
          textCapitalization: TextCapitalization.sentences,
          onFieldSubmitted: (_) => _ask(),
          validator: (_) =>
              widget.level == null && !_choosing ? l10n.jobTextFirst : null,
        ),
        Text(l10n.aiMealPrivacy, style: theme.textTheme.bodySmall),
        OutlinedButton.icon(
          onPressed: _busy ? null : _ask,
          icon: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.auto_awesome),
          label: Text(l10n.jobTextAsk),
        ),
        if (_message case final message?) Text(message),
        if (_choosing)
          ChoiceField<ActivityLevel>(
            label: l10n.dailyJobWhich,
            options: widget.levels,
            value: level,
            onChanged: widget.onLevel,
          )
        else if (level != null) ...[
          Text(
            l10n.dailyJobLevel(widget.levels[level]!),
            style: theme.textTheme.bodySmall,
          ),
          TextButton(
            onPressed: () => setState(() => _choosing = true),
            child: Text(l10n.jobTextChange),
          ),
        ],
      ],
    );
  }
}
