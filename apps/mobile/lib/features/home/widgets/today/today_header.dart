import 'package:flutter/material.dart';

import '../../../../widgets/breakpoints.dart';
import '../../../../widgets/screen_header.dart';

/// Who and which day, with the way to another day beside or below.
class TodayHeader extends StatelessWidget {
  const TodayHeader({
    required this.greeting,
    required this.date,
    required this.switcher,
    super.key,
  });

  final String greeting;
  final DateTime date;
  final Widget switcher;

  @override
  Widget build(BuildContext context) {
    final title = ScreenHeader(
      eyebrow: MaterialLocalizations.of(context).formatFullDate(date),
      title: greeting,
    );

    return Breakpoints.isWide(context)
        ? Row(
            spacing: 20,
            children: [
              Expanded(child: title),
              SizedBox(width: 300, child: switcher),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [title, switcher],
          );
  }
}
