import 'package:flutter/material.dart';

import 'features/home/home_page.dart';
import 'l10n/app_localizations.dart';
import 'theme/app_theme.dart';

class NoriApp extends StatelessWidget {
  const NoriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const HomePage(),
    );
  }
}
