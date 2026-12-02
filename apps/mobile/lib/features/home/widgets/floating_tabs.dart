import 'package:flutter/material.dart';

import '../../../widgets/soft_card.dart';

typedef FloatingTab = ({IconData icon, IconData selectedIcon, String label});

/// A flat pill of equal tabs above the bottom edge, with a round add button
/// beside it. A filled shape slides under the chosen tab.
class FloatingTabs extends StatelessWidget {
  const FloatingTabs({
    required this.tabs,
    required this.selected,
    required this.onSelect,
    required this.addLabel,
    required this.onAdd,
    super.key,
  });

  static const _slide = Duration(milliseconds: 320);
  static const _curve = Curves.easeInOutCubic;

  final List<FloatingTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;
  final String addLabel;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _slide;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
        child: Row(
          children: [
            Expanded(
              child: SoftCard(
                radius: 32,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: AnimatedAlign(
                          duration: duration,
                          curve: _curve,
                          alignment: Alignment(
                            selected / (tabs.length - 1) * 2 - 1,
                            0,
                          ),
                          child: FractionallySizedBox(
                            widthFactor: 1 / tabs.length,
                            heightFactor: 1,
                            child: DecoratedBox(
                              decoration: ShapeDecoration(
                                shape: const StadiumBorder(),
                                color: colors.primaryContainer,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          for (final (index, tab) in tabs.indexed)
                            Expanded(
                              child: _item(context, index, tab, duration),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox.square(
              dimension: 64,
              child: IconButton.filled(
                tooltip: addLabel,
                style: IconButton.styleFrom(
                  backgroundColor: colors.onSurface,
                  foregroundColor: colors.surface,
                ),
                iconSize: 30,
                icon: const Icon(Icons.add),
                onPressed: onAdd,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    int index,
    FloatingTab tab,
    Duration duration,
  ) {
    final theme = Theme.of(context);
    final chosen = index == selected;

    return Tooltip(
      message: tab.label,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        selected: chosen,
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () => onSelect(index),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            // The colour changes as the shape arrives, not before it.
            child: TweenAnimationBuilder<Color?>(
              duration: duration,
              curve: _curve,
              tween: ColorTween(
                end: chosen
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
              ),
              builder: (context, color, _) => Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(chosen ? tab.selectedIcon : tab.icon, color: color),
                  // The bar keeps its height however large the text is.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      tab.label,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
