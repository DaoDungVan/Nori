import 'package:flutter/material.dart';

/// The pages of the tabs. A page stays as it was once visited, so coming back
/// does not rebuild it. The old page fades out, then the new one slides in from
/// the side its tab is on.
class TabStack extends StatefulWidget {
  const TabStack({required this.index, required this.pages, super.key});

  final int index;
  final List<Widget> pages;

  @override
  State<TabStack> createState() => _TabStackState();
}

class _TabStackState extends State<TabStack>
    with SingleTickerProviderStateMixin {
  static const _leave = Interval(0, 0.35, curve: Curves.easeIn);
  static const _arrive = Interval(0.35, 1, curve: Curves.easeOutCubic);
  static const _shift = 28.0;

  late final _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
    value: 1,
  );
  late final _visited = {widget.index};
  late int _previous = widget.index;

  @override
  void didUpdateWidget(TabStack old) {
    super.didUpdateWidget(old);
    if (old.index == widget.index) return;
    _previous = old.index;
    _visited.add(widget.index);
    if (MediaQuery.disableAnimationsOf(context)) {
      _turn.value = 1;
    } else {
      _turn.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  Widget _layer(int index, Widget page) {
    final current = index == widget.index;

    return AnimatedBuilder(
      animation: _turn,
      builder: (context, child) {
        final leaving = index == _previous && !current && _turn.value < 1;
        final arrived = _arrive.transform(_turn.value);
        final side = widget.index > _previous ? 1 : -1;

        return Offstage(
          offstage: !current && !leaving,
          child: IgnorePointer(
            ignoring: !current,
            child: Opacity(
              opacity: current ? arrived : 1 - _leave.transform(_turn.value),
              child: Transform.translate(
                offset: Offset(current ? side * _shift * (1 - arrived) : 0, 0),
                child: child,
              ),
            ),
          ),
        );
      },
      // Hidden pages stop their loops.
      child: TickerMode(enabled: current, child: page),
    );
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      for (final (index, page) in widget.pages.indexed)
        KeyedSubtree(
          key: ValueKey(index),
          child: _visited.contains(index)
              ? _layer(index, page)
              : const SizedBox.shrink(),
        ),
    ],
  );
}
