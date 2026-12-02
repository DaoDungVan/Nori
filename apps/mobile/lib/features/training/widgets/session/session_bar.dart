import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

/// The rest countdown and the button that ends the session.
class SessionBar extends StatelessWidget {
  const SessionBar({
    required this.rest,
    required this.onSkipRest,
    required this.onFinish,
    super.key,
  });

  /// Seconds left to rest; zero hides the countdown.
  final int rest;
  final VoidCallback onSkipRest;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (rest > 0)
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.sessionRest('$rest'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: onSkipRest,
                    child: Text(l10n.sessionSkipRest),
                  ),
                ],
              ),
            FilledButton(onPressed: onFinish, child: Text(l10n.sessionFinish)),
          ],
        ),
      ),
    );
  }
}
