import 'dart:async';

import 'package:flutter/material.dart';

import 'features/auth/auth_api.dart';
import 'features/auth/auth_gate.dart';
import 'features/auth/storage/session_storage.dart';
import 'features/settings/theme_controller.dart';
import 'l10n/app_localizations.dart';
import 'theme/app_theme.dart';

class NoriApp extends StatefulWidget {
  const NoriApp({this.api, this.storage = const SessionStorage(), super.key});

  /// Tests pass their own; the app talks to the configured server.
  final AuthApi? api;
  final SessionStorage storage;

  @override
  State<NoriApp> createState() => _NoriAppState();
}

class _NoriAppState extends State<NoriApp> {
  late final AuthApi _api = widget.api ?? AuthApi();

  final _look = ThemeController();

  @override
  void initState() {
    super.initState();
    unawaited(_look.load());
  }

  @override
  void dispose() {
    _look.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      controller: _look,
      child: ValueListenableBuilder(
        valueListenable: _look,
        builder: (context, mode, _) => MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: mode,
          home: AuthGate(api: _api, storage: widget.storage),
        ),
      ),
    );
  }
}
