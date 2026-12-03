import 'dart:async';

import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/mascot/nori_greeting.dart';
import '../body/body_gate.dart';
import '../home/home_page.dart';
import 'auth_api.dart';
import 'auth_page.dart';
import 'storage/session_storage.dart';

/// Chooses between the sign-in screen and the app, from the stored token.
class AuthGate extends StatefulWidget {
  const AuthGate({required this.api, required this.storage, super.key});

  final AuthApi api;
  final SessionStorage storage;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  /// Long enough for Nori to wave when the app opens.
  static const _greeting = Duration(milliseconds: 1600);

  bool _loading = true;
  bool _unreachable = false;
  Session? _session;

  @override
  void initState() {
    super.initState();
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

  Future<void> _restore({Future<void>? atLeast}) async {
    setState(() {
      _loading = true;
      _unreachable = false;
    });
    try {
      final token = await widget.storage.read();
      final session = token == null ? null : await widget.api.restore(token);
      if (token != null && session == null) await widget.storage.clear();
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
    setState(() => _session = session);
  }

  Future<void> _signOut() async {
    final session = _session;
    await widget.storage.clear();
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
    final api = ApiClient(
      token: session.token,
      client: widget.api.client,
      baseUrl: widget.api.baseUrl,
    );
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
