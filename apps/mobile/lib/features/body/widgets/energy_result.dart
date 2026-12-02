import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/display_text.dart';
import '../../../widgets/soft_card.dart';
import '../models/body_profile.dart';

/// What the body burns, and the daily targets that may be offered.
class EnergyResult extends StatefulWidget {
  const EnergyResult({
    required this.estimate,
    required this.onUse,
    required this.onLater,
    required this.onBack,
    this.current,
    super.key,
  });

  final EnergyEstimate estimate;

  /// The daily target saved now, or null when none is.
  final int? current;
  final Future<void> Function(int kcal) onUse;
  final VoidCallback onLater;
  final VoidCallback onBack;

  @override
  State<EnergyResult> createState() => _EnergyResultState();
}

class _EnergyResultState extends State<EnergyResult> {
  /// Nothing is picked for the user.
  int? _target;
  bool _confirmed = false;
  bool _busy = false;
  String? _problem;

  Future<void> _use() async {
    final l10n = AppLocalizations.of(context);
    final target = _target;
    if (target == null || !_confirmed) {
      setState(
        () => _problem = target == null
            ? l10n.bodyChooseOne
            : l10n.goalConfirmRequired,
      );
      return;
    }
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      await widget.onUse(target);
    } on ApiException catch (exception) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _problem = apiErrorText(l10n, exception.error);
      });
    }
  }

  Widget _option(String title, String meaning, int kcal) {
    final l10n = AppLocalizations.of(context);
    final picked = _target == kcal;
    return SoftCard(
      child: ListTile(
        selected: picked,
        leading: Icon(
          picked ? Icons.radio_button_checked : Icons.radio_button_off,
        ),
        title: Text(title),
        subtitle: Text('${l10n.energyUpTo(formatNumber(kcal))}\n$meaning'),
        onTap: () => setState(() => _target = kcal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final estimate = widget.estimate;
    final burn = estimate.dailyBurnKcal;
    final resting = estimate.restingKcal;
    final lose = estimate.loseTargetKcal;
    final maintain = estimate.maintainTargetKcal;
    final minor = estimate.limit == EnergyLimit.underAge;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        if (minor)
          Text(l10n.energyUnderAge)
        else ...[
          if (burn != null) ...[
            Text(l10n.energyTitle, textAlign: TextAlign.center),
            Text(
              l10n.kcalValue(formatNumber(burn)),
              textAlign: TextAlign.center,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
          if (resting != null)
            Text(
              l10n.energyResting(formatNumber(resting)),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          if (estimate.limit == EnergyLimit.underweight)
            Text(l10n.energyUnderweight),
          Text(l10n.energyChoose, style: theme.textTheme.titleMedium),
          if (widget.current case final current?)
            Text(l10n.energyCurrent(formatNumber(current))),
          if (lose != null)
            _option(l10n.energyLose, l10n.energyLoseMeaning, lose),
          if (maintain != null)
            _option(l10n.energyMaintain, l10n.energyMaintainMeaning, maintain),
          CheckboxListTile(
            value: _confirmed,
            onChanged: (value) => setState(() => _confirmed = value ?? false),
            title: Text(l10n.goalConfirm),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
        ],
        Text(l10n.energyNote, style: theme.textTheme.bodySmall),
        if (_problem case final problem?)
          Semantics(
            liveRegion: true,
            child: Text(
              problem,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        if (minor)
          FilledButton(onPressed: widget.onLater, child: Text(l10n.energyEnter))
        else ...[
          FilledButton(
            onPressed: _busy ? null : _use,
            child: Text(l10n.energyUse),
          ),
          TextButton(
            onPressed: _busy ? null : widget.onLater,
            child: Text(l10n.energyLater),
          ),
        ],
        TextButton(
          onPressed: _busy ? null : widget.onBack,
          child: Text(l10n.energyBack),
        ),
      ],
    );
  }
}
