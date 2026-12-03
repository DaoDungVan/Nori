import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'auth_api.dart';

/// OAuth client ids from Google Cloud. They name the app and are not secrets;
/// the client secret stays on the server.
/// A fork passes its own with --dart-define; the iOS one also has a URL scheme
/// in ios/Runner/Info.plist.
const _serverClientId = String.fromEnvironment(
  'GOOGLE_SERVER_CLIENT_ID',
  defaultValue:
      '309438423863-mtmd442u22ph4bumrpsiv99650h19m8i'
      '.apps.googleusercontent.com',
);
const _iosClientId = String.fromEnvironment(
  'GOOGLE_IOS_CLIENT_ID',
  defaultValue:
      '309438423863-dhuf9oi73hqv9t1irm0hgfg7boe66l41'
      '.apps.googleusercontent.com',
);

/// The Google account of the phone. Only its signed token goes to our server,
/// which checks it.
class GoogleIdentity {
  const GoogleIdentity();

  static Future<void>? _ready;

  static bool get _onIos => defaultTargetPlatform == TargetPlatform.iOS;

  /// False where sign-in is not set up, so that no dead button is shown. The
  /// browser preview is left out.
  bool get available =>
      !kIsWeb &&
      _serverClientId.isNotEmpty &&
      (defaultTargetPlatform == TargetPlatform.android ||
          (_onIos && _iosClientId.isNotEmpty));

  Future<void> _initialize() => _ready ??= GoogleSignIn.instance.initialize(
    clientId: _onIos ? _iosClientId : null,
    serverClientId: _serverClientId,
  );

  /// Null when the user closed the account picker.
  Future<String?> idToken() async {
    try {
      await _initialize();
      final account = await GoogleSignIn.instance.authenticate();
      final token = account.authentication.idToken;
      if (token == null) throw const AuthException(AuthError.google);
      return token;
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) return null;
      throw const AuthException(AuthError.google);
    } on PlatformException {
      throw const AuthException(AuthError.google);
    }
  }

  /// So that the next sign-in asks which account again.
  Future<void> signOut() async {
    if (!available) return;
    try {
      await _initialize();
      await GoogleSignIn.instance.signOut();
    } on Object {
      // The app's own session is already gone.
    }
  }
}
