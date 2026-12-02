import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/soft_card.dart';
import 'theme_controller.dart';

/// Light, dark or follow the system.
class ThemePicker extends StatelessWidget {
  const ThemePicker({required this.controller, super.key});

  final ThemeController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final choices = {
      ThemeMode.light: l10n.themeLight,
      ThemeMode.dark: l10n.themeDark,
      ThemeMode.system: l10n.themeSystem,
    };

    return SoftCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.themeTitle, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final MapEntry(key: mode, value: label) in choices.entries)
                  ChoiceChip(
                    label: Text(label),
                    showCheckmark: false,
                    selected: controller.value == mode,
                    onSelected: (_) => unawaited(controller.pick(mode)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
