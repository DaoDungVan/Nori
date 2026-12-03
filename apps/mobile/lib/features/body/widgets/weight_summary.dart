import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/soft_card.dart';
import '../models/body_profile.dart';

/// BMI and the weights that fit the height. Says nothing about nutrients.
class WeightSummary extends StatelessWidget {
  const WeightSummary({required this.estimate, super.key});

  final EnergyEstimate estimate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final bmi = estimate.bmi;
    final range = estimate.referenceKg;
    if (bmi == null) return const SizedBox.shrink();

    // A low weight has its own message, which also explains what is offered.
    final meaning = switch (estimate.band) {
      WeightBand.within => l10n.bmiWithin,
      WeightBand.above => l10n.bmiAbove,
      _ => null,
    };

    return SoftCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 4,
          children: [
            Text(
              l10n.bmiValue(bmi.toStringAsFixed(1).replaceAll('.', ',')),
              style: theme.textTheme.titleMedium,
            ),
            if (meaning != null) Text(meaning),
            if (range != null) Text(l10n.bmiRange(range.min, range.max)),
            Text(l10n.bmiNote, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
