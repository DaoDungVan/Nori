import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import 'floating_tabs.dart';

/// The navigation of a wide window: the same tabs and the two things to add.
class SideNav extends StatelessWidget {
  const SideNav({
    required this.tabs,
    required this.selected,
    required this.onSelect,
    required this.onAddMeal,
    required this.onAddWorkout,
    super.key,
  });

  final List<FloatingTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;
  final VoidCallback onAddMeal;
  final VoidCallback onAddWorkout;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Material(
      color: colors.surfaceContainerLowest,
      child: SizedBox(
        width: 232,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 6,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 18),
                  child: Row(
                    spacing: 10,
                    children: [
                      Image.asset('assets/images/nori-logo.png', width: 40),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            l10n.appTitle,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                for (final (index, tab) in tabs.indexed)
                  ListTile(
                    selected: index == selected,
                    selectedTileColor: colors.surfaceContainerHighest,
                    selectedColor: colors.onSurface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    leading: Icon(
                      index == selected ? tab.selectedIcon : tab.icon,
                    ),
                    title: Text(tab.label),
                    onTap: () => onSelect(index),
                  ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: onAddMeal,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.addMeal),
                ),
                OutlinedButton.icon(
                  onPressed: onAddWorkout,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.addWorkout),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
