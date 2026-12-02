import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/breakpoints.dart';
import '../../../widgets/display_text.dart';
import '../../../widgets/mascot/nori_greeting.dart';
import '../../../widgets/motion/appear.dart';
import '../day_controller.dart';

/// Frame of a tab: loading, error with retry, or the content.
class DayScroll extends StatelessWidget {
  const DayScroll({
    required this.day,
    required this.header,
    required this.children,
    this.maxWidth = Breakpoints.column,
    super.key,
  });

  /// Widest the content gets; it is centred in a wider window.
  final double maxWidth;

  final DayController day;
  final Widget header;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final error = day.error;

    // Room for the floating tabs, so the last row can be scrolled clear.
    final below = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: day.load,
        // Not a lazy list: scrolling back must not replay the entrance.
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + below),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: _content(l10n, error),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(AppLocalizations l10n, ApiError? error) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      header,
      const SizedBox(height: 16),
      if (error != null) ...[
        Text(apiErrorText(l10n, error), textAlign: TextAlign.center),
        TextButton(onPressed: day.load, child: Text(l10n.retry)),
      ],
      if (day.loaded)
        for (final (order, child) in children.indexed)
          Appear(order: order.clamp(0, 5), child: child)
      else if (error == null)
        Padding(
          padding: const EdgeInsets.all(48),
          child: Center(
            // Nori greets while the app opens; later waits are short.
            child: day.opening
                ? const NoriGreeting(size: 160)
                : const CircularProgressIndicator(),
          ),
        ),
    ],
  );
}
