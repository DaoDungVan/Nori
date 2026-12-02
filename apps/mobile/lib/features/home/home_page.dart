import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/mascot/nori_mascot.dart';

/// Empty state of the dashboard. Entry points are added with their features,
/// so that nothing on screen looks tappable without doing anything.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                NoriMascot(label: l10n.mascotLabel),
                const SizedBox(height: 16),
                Text(
                  l10n.homeEmptyTitle,
                  style: textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.homeEmptyBody,
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
