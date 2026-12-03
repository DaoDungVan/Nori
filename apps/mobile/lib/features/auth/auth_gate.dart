import 'dart:async';

import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/mascot/nori_greeting.dart';
import '../body/body_gate.dart';
import '../home/home_page.dart';
import '../reminders/reminders.dart';
import '../settings/theme_controller.dart';
import '../sync/account_sync.dart';
import 'auth_api.dart';
import 'auth_page.dart';
import 'google_identity.dart';
import 'storage/session_storage.dart';

/// Chooses between the sign-in screen and the app, from the stored token.
class AuthGate extends StatefulWidget {
  const AuthGate({required this.api, required this.storage, super.key});

  final AuthApi api;
  final SessionStorage storage;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> with WidgetsBindingObserver {
  /// Long enough for Nori to wave when the app opens.
  static const _greeting = Duration(milliseconds: 1600);

  bool _loading = true;
  bool _unreachable = false;
  Session? _session;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // With reduced motion there is no wave to wait for.
    final still = WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations;
    unawaited(
      _restore(atLeast: still ? null : Future<void>.delayed(_greeting)),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Opening the app pushes the "long time no see" reminders further away.
    final session = _session;
    if (state == AppLifecycleState.resumed && session != null) {
      unawaited(const Reminders().sync(session.userId));
    }
  }

  ApiClient _apiFor(Session session) => ApiClient(
    token: session.token,
    client: widget.api.client,
    baseUrl: widget.api.baseUrl,
  );

  /// Brings the account's settings to this device before the app shows them.
  Future<void> _follow(Session session) async {
    final sync = AccountSync(_apiFor(session), session.userId)..start();
    // A slow network must not keep the app closed; it finishes on its own.
    await sync.restore().timeout(const Duration(seconds: 8), onTimeout: () {});
    if (!mounted) return;
    unawaited(ThemeScope.maybeOf(context)?.load());
    unawaited(const Reminders().sync(session.userId, ask: true));
  }

  Future<void> _restore({Future<void>? atLeast}) async {
    setState(() {
      _loading = true;
      _unreachable = false;
    });
    try {
      final token = await widget.storage.read();
      final session = token == null ? null : await widget.api.restore(token);
      if (token != null && session == null) await widget.storage.clear();
      if (session != null && mounted) await _follow(session);
      await atLeast;
      if (!mounted) return;
      setState(() {
        _session = session;
        _loading = false;
      });
    } on AuthException {
      // The token is kept: the server could not be asked about it.
      await atLeast;
      if (!mounted) return;
      setState(() {
        _unreachable = true;
        _loading = false;
      });
    }
  }

  Future<void> _signedIn(Session session) async {
    await widget.storage.save(session.token);
    if (!mounted) return;
    await _follow(session);
    if (!mounted) return;
    setState(() => _session = session);
  }

  Future<void> _signOut() async {
    final session = _session;
    await widget.storage.clear();
    AccountSync.stop();
    unawaited(const GoogleIdentity().signOut());
    if (session != null) unawaited(const Reminders().clear(session.userId));
    if (!mounted) return;
    setState(() => _session = null);
    if (session == null) return;
    try {
      await widget.api.signOut(session.token);
    } on AuthException {
      // Already signed out on this device; the server session will expire.
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: NoriGreeting()));
    }
    if (_unreachable) return _Unreachable(onRetry: _restore);

    final session = _session;
    if (session == null) {
      return AuthPage(api: widget.api, onSignedIn: _signedIn);
    }
    final api = _apiFor(session);
    return BodyGate(
      key: ValueKey(session.token),
      api: api,
      userId: session.userId,
      onSignOut: _signOut,
      child: HomePage(
        name: session.name,
        userId: session.userId,
        api: api,
        onSignOut: _signOut,
      ),
    );
  }
}

class _Unreachable extends StatelessWidget {
  const _Unreachable({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.errorNetwork, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(onPressed: onRetry, child: Text(l10n.retry)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
