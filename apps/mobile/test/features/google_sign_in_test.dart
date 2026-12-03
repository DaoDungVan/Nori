import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nori/features/auth/auth_api.dart';
import 'package:nori/features/auth/google_identity.dart';
import 'package:nori/features/auth/widgets/google_button.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:nori/theme/app_theme.dart';

class _Google extends GoogleIdentity {
  const _Google({this.token = 'google-token', this.shown = true});

  /// Null stands for a closed account picker.
  final String? token;
  final bool shown;

  @override
  bool get available => shown;

  @override
  Future<String?> idToken() async => token;
}

final _sent = <Map<String, Object?>>[];
Session? _session;

Future<void> _show(
  WidgetTester tester,
  GoogleIdentity google, {
  int status = 200,
  Map<String, Object?>? body,
}) async {
  _sent.clear();
  _session = null;
  final client = MockClient((request) async {
    expect(request.url.path, '/api/auth/sign-in/social');
    _sent.add(jsonDecode(request.body) as Map<String, Object?>);
    return http.Response(
      jsonEncode(
        body ??
            {
              'user': {'id': 'u1', 'name': 'An'},
            },
      ),
      status,
      headers: {'set-auth-token': 'token-1'},
    );
  });
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      home: Scaffold(
        body: GoogleButton(
          api: AuthApi(client: client, baseUrl: 'http://test'),
          onSignedIn: (session) async => _session = session,
          google: google,
        ),
      ),
    ),
  );
}

Future<void> _press(WidgetTester tester) async {
  await tester.tap(find.text('Tiếp tục với Google'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('is not shown where Google is not set up', (tester) async {
    await _show(tester, const _Google(shown: false));
    expect(find.text('Tiếp tục với Google'), findsNothing);
  });

  testWidgets('signs in with the token of the phone', (tester) async {
    await _show(tester, const _Google());
    await _press(tester);

    expect(_sent.single, {
      'provider': 'google',
      'idToken': {'token': 'google-token'},
    });
    expect(_session?.token, 'token-1');
    expect(_session?.userId, 'u1');
  });

  testWidgets('does nothing when the picker is closed', (tester) async {
    await _show(tester, const _Google(token: null));
    await _press(tester);

    expect(_sent, isEmpty);
    expect(_session, isNull);
  });

  testWidgets('says to use the password of an existing account', (
    tester,
  ) async {
    await _show(
      tester,
      const _Google(),
      status: 401,
      body: {'code': 'OAUTH_LINK_ERROR', 'message': 'account not linked'},
    );
    await _press(tester);

    expect(find.textContaining('đã đăng ký bằng mật khẩu'), findsOneWidget);
    expect(_session, isNull);
  });
}
