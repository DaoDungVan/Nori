import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/motion/switching.dart';
import '../auth_api.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({
    required this.api,
    required this.signingUp,
    required this.onSignedIn,
    required this.onSwitch,
    super.key,
  });

  final AuthApi api;
  final bool signingUp;
  final Future<void> Function(Session session) onSignedIn;
  final VoidCallback onSwitch;

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  static const _minPasswordLength = 8;

  // ASCII only: a Vietnamese keyboard can turn "test" into "tét".
  static final _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _showPassword = false;
  bool _busy = false;
  AuthError? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  /// Moves between signing in and signing up, keeping what was typed but not
  /// the complaints about the other form.
  void _switch() {
    final typed = [
      for (final field in [_name, _email, _password]) (field, field.text),
    ];
    _form.currentState!.reset();
    for (final (field, text) in typed) {
      field.text = text;
    }
    setState(() => _error = null);
    widget.onSwitch();
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final email = _email.text.trim();
      final session = widget.signingUp
          ? await widget.api.signUp(
              name: _name.text.trim(),
              email: email,
              password: _password.text,
            )
          : await widget.api.signIn(email: email, password: _password.text);
      await widget.onSignedIn(session);
    } on AuthException catch (exception) {
      if (!mounted) return;
      setState(() => _error = exception.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _message(AppLocalizations l10n, AuthError error) => switch (error) {
    AuthError.wrongCredentials => l10n.errorWrongCredentials,
    AuthError.emailTaken => l10n.errorEmailTaken,
    AuthError.invalidInput => l10n.errorInvalidInput,
    AuthError.tooManyAttempts => l10n.errorTooManyAttempts,
    AuthError.network => l10n.errorNetwork,
    AuthError.server => l10n.errorServer,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final error = _error;
    const gap = SizedBox(height: 12);

    return AutofillGroup(
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Reveal(
              visible: widget.signingUp,
              child: Padding(
                // The top is room for the raised label; Reveal clips outside it.
                padding: const EdgeInsets.only(top: 8, bottom: 12),
                child: TextFormField(
                  controller: _name,
                  decoration: InputDecoration(labelText: l10n.nameLabel),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.givenName],
                  // Not asked for while the field is on its way out.
                  validator: (value) =>
                      widget.signingUp && (value ?? '').trim().isEmpty
                      ? l10n.nameRequired
                      : null,
                ),
              ),
            ),
            TextFormField(
              controller: _email,
              decoration: InputDecoration(labelText: l10n.emailLabel),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autocorrect: false,
              enableSuggestions: false,
              autofillHints: const [AutofillHints.email],
              validator: (value) => _emailPattern.hasMatch((value ?? '').trim())
                  ? null
                  : l10n.emailInvalid,
            ),
            gap,
            TextFormField(
              controller: _password,
              decoration: InputDecoration(
                labelText: l10n.passwordLabel,
                suffixIcon: IconButton(
                  tooltip: _showPassword
                      ? l10n.hidePassword
                      : l10n.showPassword,
                  icon: Icon(
                    _showPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () =>
                      setState(() => _showPassword = !_showPassword),
                ),
              ),
              obscureText: !_showPassword,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              autofillHints: [
                widget.signingUp
                    ? AutofillHints.newPassword
                    : AutofillHints.password,
              ],
              validator: (value) => (value ?? '').length < _minPasswordLength
                  ? l10n.passwordTooShort(_minPasswordLength)
                  : null,
            ),
            if (error != null) ...[
              gap,
              Semantics(
                liveRegion: true,
                child: Text(
                  _message(l10n, error),
                  style: TextStyle(color: colors.error),
                ),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _busy ? null : _submit,
              child: _busy
                  ? const SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : FadingText(widget.signingUp ? l10n.signUp : l10n.signIn),
            ),
            gap, // so the highlight on hover does not touch the button above
            TextButton(
              onPressed: _busy ? null : _switch,
              child: FadingText(
                widget.signingUp ? l10n.goToSignIn : l10n.goToSignUp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
