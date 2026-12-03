import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../auth_api.dart';
import '../auth_messages.dart';
import '../google_identity.dart';

/// Signs in or up with the Google account of the phone. Takes no room where
/// Google sign-in is not set up.
class GoogleButton extends StatefulWidget {
  const GoogleButton({
    required this.api,
    required this.onSignedIn,
    this.google = const GoogleIdentity(),
    super.key,
  });

  final AuthApi api;
  final Future<void> Function(Session session) onSignedIn;
  final GoogleIdentity google;

  @override
  State<GoogleButton> createState() => _GoogleButtonState();
}

class _GoogleButtonState extends State<GoogleButton> {
  bool _busy = false;
  AuthError? _error;

  Future<void> _signIn() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final token = await widget.google.idToken();
      if (token != null) {
        await widget.onSignedIn(await widget.api.signInWithGoogle(token));
      }
    } on AuthException catch (exception) {
      if (mounted) setState(() => _error = exception.error);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.google.available) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          OutlinedButton.icon(
            onPressed: _busy ? null : _signIn,
            icon: _busy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.account_circle_outlined),
            label: Text(l10n.continueWithGoogle),
          ),
          if (_error case final error?)
            Text(
              authErrorText(l10n, error),
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.error),
            ),
        ],
      ),
    );
  }
}
