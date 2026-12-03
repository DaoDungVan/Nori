import '../../l10n/app_localizations.dart';
import 'auth_api.dart';

/// What to tell the user when signing in or up fails.
String authErrorText(AppLocalizations l10n, AuthError error) => switch (error) {
  AuthError.wrongCredentials => l10n.errorWrongCredentials,
  AuthError.emailTaken => l10n.errorEmailTaken,
  AuthError.invalidInput => l10n.errorInvalidInput,
  AuthError.tooManyAttempts => l10n.errorTooManyAttempts,
  AuthError.network => l10n.errorNetwork,
  AuthError.server => l10n.errorServer,
  AuthError.google => l10n.errorGoogle,
  AuthError.accountNotLinked => l10n.errorAccountNotLinked,
};
