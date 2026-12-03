import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/mascot/nori_mascot.dart';
import '../../widgets/motion/switching.dart';
import 'auth_api.dart';
import 'widgets/auth_form.dart';
import 'widgets/google_button.dart';

/// The mascot greets the user above the sign-in or sign-up form.
class AuthPage extends StatefulWidget {
  const AuthPage({required this.api, required this.onSignedIn, super.key});

  final AuthApi api;
  final Future<void> Function(Session session) onSignedIn;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool _signingUp = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(child: NoriMascot(label: l10n.mascotLabel, size: 150)),
                  const SizedBox(height: 8),
                  FadingText(
                    _signingUp ? l10n.signUpTitle : l10n.signInTitle,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  FadingText(
                    _signingUp ? l10n.signUpSubtitle : l10n.signInSubtitle,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  AuthForm(
                    api: widget.api,
                    signingUp: _signingUp,
                    onSignedIn: widget.onSignedIn,
                    onSwitch: () => setState(() => _signingUp = !_signingUp),
                  ),
                  GoogleButton(api: widget.api, onSignedIn: widget.onSignedIn),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
