import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/choice_field.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/display_text.dart';
import '../../../widgets/number_field.dart';
import '../models/body_profile.dart';
import 'daily_life_field.dart';

/// The form for height, weight, birth year, sex and daily activity.
class BodyFields extends StatefulWidget {
  const BodyFields({
    required this.onSubmit,
    required this.guess,
    this.initial,
    this.onDelete,
    this.userId = '',
    super.key,
  });

  final BodyInput? initial;
  final String userId;
  final Future<ActivityLevel?> Function(String text, int birthYear) guess;
  final Future<void> Function(BodyInput input) onSubmit;
  final Future<void> Function()? onDelete;

  @override
  State<BodyFields> createState() => _BodyFieldsState();
}

class _BodyFieldsState extends State<BodyFields> {
  final _form = GlobalKey<FormState>();
  late final _height = TextEditingController(
    text: widget.initial?.heightCm.toString(),
  );
  late final _weight = TextEditingController(
    text: widget.initial?.weightKg.toString().replaceAll('.0', ''),
  );
  late final _year = TextEditingController(
    text: widget.initial?.birthYear.toString(),
  );
  late Sex? _sex = widget.initial?.sex;
  late ActivityLevel? _activity = widget.initial?.activity;
  bool _busy = false;
  ApiError? _error;

  @override
  void dispose() {
    _height.dispose();
    _weight.dispose();
    _year.dispose();
    super.dispose();
  }

  static double? _kilograms(String? text) =>
      double.tryParse((text ?? '').replaceAll(',', '.'));

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on ApiException catch (exception) {
      if (mounted) setState(() => _error = exception.error);
    }
    if (mounted) setState(() => _busy = false);
  }

  void _submit() {
    if (_busy || !_form.currentState!.validate()) return;
    _run(
      () => widget.onSubmit(
        BodyInput(
          heightCm: int.parse(_height.text),
          weightKg: _kilograms(_weight.text)!,
          birthYear: int.parse(_year.text),
          sex: _sex!,
          activity: _activity!,
        ),
      ),
    );
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final agreed = await confirm(
      context,
      question: l10n.deleteQuestion(l10n.bodyTileTitle),
      action: l10n.delete,
    );
    if (agreed && mounted) await _run(widget.onDelete!);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final error = _error;

    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Text(l10n.bodyTitle, style: theme.textTheme.headlineSmall),
          Text(l10n.bodyIntro),
          // The limits mirror packages/shared/src/body.ts.
          NumberField(
            controller: _height,
            label: l10n.bodyHeight,
            min: 100,
            max: 250,
          ),
          TextFormField(
            controller: _weight,
            decoration: InputDecoration(labelText: l10n.bodyWeight),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
            ],
            textInputAction: TextInputAction.next,
            validator: (text) {
              final value = _kilograms(text);
              return value == null || value < 25 || value > 300
                  ? l10n.numberRange(25, 300)
                  : null;
            },
          ),
          NumberField(
            controller: _year,
            label: l10n.bodyBirthYear,
            min: 1900,
            max: DateTime.now().year,
          ),
          ChoiceField<Sex>(
            label: l10n.bodySex,
            options: {Sex.female: l10n.bodyFemale, Sex.male: l10n.bodyMale},
            value: _sex,
            onChanged: (value) => setState(() => _sex = value),
          ),
          DailyLifeField(
            userId: widget.userId,
            guess: widget.guess,
            birthYear: () => int.tryParse(_year.text),
            initial: widget.initial?.activity,
            onChanged: (value) => setState(() => _activity = value),
          ),
          if (error != null)
            Semantics(
              liveRegion: true,
              child: Text(
                apiErrorText(l10n, error),
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: _busy
                ? const SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  )
                : Text(l10n.bodyCalculate),
          ),
          if (widget.onDelete != null)
            TextButton(
              onPressed: _busy ? null : _delete,
              child: Text(l10n.bodyDelete),
            ),
        ],
      ),
    );
  }
}
