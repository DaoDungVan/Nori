import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'nori_mascot.dart';

/// Nori waving hello while the app gets ready.
class NoriGreeting extends StatelessWidget {
  const NoriGreeting({this.size = 200, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        NoriMascot(label: l10n.mascotLabel, size: size, greeting: true),
        Semantics(
          liveRegion: true,
          child: Text(
            l10n.hello,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
