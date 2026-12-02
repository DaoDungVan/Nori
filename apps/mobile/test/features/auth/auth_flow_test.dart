import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nori/app.dart';
import 'package:nori/features/auth/auth_api.dart';
import 'package:nori/features/auth/storage/session_storage.dart';
import 'package:nori/features/home/home_page.dart';
import 'package:nori/features/settings/storage/theme_storage.dart';
import 'package:nori/features/settings/theme_controller.dart';
import 'package:nori/widgets/mascot/nori_greeting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../home/fake_server.dart';

const _storage = SessionStorage();

http.Response _signedIn() => http.Response(
  jsonEncode({
    'user': {'name': 'An'},
  }),
  200,
  headers: {
    'set-auth-token': 'token-1',
    'content-type': 'application/json; charset=utf-8',
  },
);

Future<void> _open(
  WidgetTester tester,
  Future<http.Response> Function(http.Request) server,
) async {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final data = FakeServer();
  await tester.pumpWidget(
    NoriApp(
      api: AuthApi(
        client: MockClient(
          (request) => request.url.path.startsWith('/api/auth/')
              ? server(request)
              : data.handle(request),
        ),
      ),
      storage: _storage,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _fill(WidgetTester tester, String label, String value) =>
    tester.enterText(find.widgetWithText(TextFormField, label), value);

Future<void> _tapButton(WidgetTester tester, String label) async {
  final button = find.widgetWithText(FilledButton, label);
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Nori waves while the app opens', (tester) async {
    await tester.pumpWidget(
      NoriApp(
        api: AuthApi(client: MockClient((request) async => _signedIn())),
        storage: _storage,
      ),
    );
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.byType(NoriGreeting), findsOneWidget);
    expect(find.text('Chào bạn!'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(NoriGreeting), findsNothing);
    expect(find.text('Chào mừng bạn trở lại'), findsOneWidget);
  });

  testWidgets('the chosen look is applied and kept for next time', (
    tester,
  ) async {
    await _storage.save('token-1');
    await _open(tester, (request) async => _signedIn());

    Brightness shown() =>
        Theme.of(tester.element(find.byType(HomePage))).brightness;
    Future<void> pick(String label) async {
      final chip = find.widgetWithText(ChoiceChip, label);
      await tester.ensureVisible(chip);
      await tester.pumpAndSettle();
      await tester.tap(chip);
      await tester.pumpAndSettle();
    }

    expect(shown(), Brightness.light);
    await tester.tap(find.byTooltip('Hồ sơ'));
    await tester.pumpAndSettle();
    await pick('Tối');
    expect(shown(), Brightness.dark);
    expect(await const ThemeStorage().read(), ThemeMode.dark);

    // A fresh start reads the stored choice.
    final next = ThemeController();
    await next.load();
    expect(next.value, ThemeMode.dark);

    // Following the system turns dark and light with the phone.
    await pick('Theo hệ thống');
    expect(shown(), Brightness.light);
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pumpAndSettle();
    expect(shown(), Brightness.dark);
    expect(await const ThemeStorage().read(), ThemeMode.system);
  });

  testWidgets('signs up, keeps the token and opens the home page', (
    tester,
  ) async {
    final requests = <http.Request>[];
    await _open(tester, (request) async {
      requests.add(request);
      return _signedIn();
    });

    await tester.ensureVisible(find.byType(TextButton));
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    await _fill(tester, 'Tên gọi', 'An');
    await _fill(tester, 'Email', ' an@example.test ');
    await _fill(tester, 'Mật khẩu', 'test-password-123');
    await _tapButton(tester, 'Tạo tài khoản');

    expect(requests.single.url.path, '/api/auth/sign-up/email');
    expect(jsonDecode(requests.single.body), {
      'name': 'An',
      'email': 'an@example.test',
      'password': 'test-password-123',
    });
    expect(find.byType(HomePage), findsOneWidget);
    expect(await _storage.read(), 'token-1');
  });

  testWidgets('switching forms keeps what was typed, not the complaints', (
    tester,
  ) async {
    await _open(tester, (request) async => _signedIn());
    Future<void> switchForm() async {
      await tester.ensureVisible(find.byType(TextButton));
      await tester.tap(find.byType(TextButton));
      await tester.pumpAndSettle();
    }

    await _fill(tester, 'Email', 'an@example.test');
    await _fill(tester, 'Mật khẩu', 'ngắn');
    await _tapButton(tester, 'Đăng nhập');
    expect(find.text('Mật khẩu cần ít nhất 8 ký tự.'), findsOneWidget);

    await switchForm();
    expect(find.widgetWithText(TextFormField, 'Tên gọi'), findsOneWidget);
    expect(find.text('an@example.test'), findsOneWidget);
    expect(find.text('Mật khẩu cần ít nhất 8 ký tự.'), findsNothing);

    await switchForm();
    expect(find.widgetWithText(TextFormField, 'Tên gọi'), findsNothing);
    expect(find.text('an@example.test'), findsOneWidget);
  });

  testWidgets('the raised name label is not cut off', (tester) async {
    await _open(tester, (request) async => _signedIn());
    await tester.ensureVisible(find.byType(TextButton));
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    final name = find.widgetWithText(TextFormField, 'Tên gọi');
    await tester.tap(name);
    await tester.pumpAndSettle();

    // The sliding area clips whatever sticks out of it.
    final clip = find.ancestor(of: name, matching: find.byType(ClipRect)).first;
    expect(
      tester.getTopLeft(find.text('Tên gọi')).dy,
      greaterThanOrEqualTo(tester.getTopLeft(clip).dy),
    );
  });

  testWidgets('the name field slides open instead of jumping', (tester) async {
    await tester.pumpWidget(
      NoriApp(
        api: AuthApi(client: MockClient((request) async => _signedIn())),
        storage: _storage,
      ),
    );
    // Past the greeting; the mascot never stops, so settling is not possible.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    final email = find.widgetWithText(TextFormField, 'Email');
    final password = find.widgetWithText(TextFormField, 'Mật khẩu');
    double gap() =>
        tester.getTopLeft(password).dy - tester.getTopLeft(email).dy;
    double top() => tester.getTopLeft(email).dy;
    final before = top();

    await tester.ensureVisible(find.byType(TextButton));
    await tester.tap(find.byType(TextButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 140));
    final between = top();
    await tester.pump(const Duration(milliseconds: 400));

    expect(between, isNot(before));
    expect(between, isNot(top()));
    expect(gap(), greaterThan(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('does not call the server with an invalid form', (tester) async {
    var calls = 0;
    await _open(tester, (request) async {
      calls += 1;
      return _signedIn();
    });

    // What a Vietnamese keyboard makes of "an@example.test".
    await _fill(tester, 'Email', 'an@ẽample.tét');
    await _fill(tester, 'Mật khẩu', 'ngắn');
    await _tapButton(tester, 'Đăng nhập');

    expect(find.text('Email chưa đúng dạng.'), findsOneWidget);
    expect(find.text('Mật khẩu cần ít nhất 8 ký tự.'), findsOneWidget);
    expect(calls, 0);
  });

  testWidgets('explains a wrong password and stays signed out', (tester) async {
    await _open(tester, (request) async => http.Response('{}', 401));

    await _fill(tester, 'Email', 'an@example.test');
    await _fill(tester, 'Mật khẩu', 'wrong-password');
    await _tapButton(tester, 'Đăng nhập');

    expect(find.text('Email hoặc mật khẩu không đúng.'), findsOneWidget);
    expect(await _storage.read(), isNull);
  });

  testWidgets('a stored token opens the app, and signing out forgets it', (
    tester,
  ) async {
    await _storage.save('token-1');
    final paths = <String>[];
    await _open(tester, (request) async {
      paths.add(request.url.path);
      expect(request.headers['authorization'], 'Bearer token-1');
      return _signedIn();
    });

    await tester.tap(find.byTooltip('Hồ sơ'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.widgetWithText(OutlinedButton, 'Đăng xuất'),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Đăng xuất'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng xuất'));
    await tester.pumpAndSettle();

    expect(paths, ['/api/auth/get-session', '/api/auth/sign-out']);
    expect(find.text('Chào mừng bạn trở lại'), findsOneWidget);
    expect(await _storage.read(), isNull);
  });

  testWidgets('an expired token leads to the sign-in screen', (tester) async {
    await _storage.save('old');
    await _open(tester, (request) async => http.Response('null', 200));

    expect(find.text('Chào mừng bạn trở lại'), findsOneWidget);
    expect(await _storage.read(), isNull);
  });

  testWidgets('keeps the token and offers a retry without a server', (
    tester,
  ) async {
    await _storage.save('token-1');
    var online = false;
    await _open(tester, (request) async {
      if (!online) throw http.ClientException('offline');
      return _signedIn();
    });

    expect(await _storage.read(), 'token-1');
    online = true;
    await tester.tap(find.text('Thử lại'));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
  });

  test('tells a taken email apart from other bad input', () async {
    Future<AuthError> errorFor(String code) async {
      final api = AuthApi(
        client: MockClient(
          (request) async => http.Response(jsonEncode({'code': code}), 422),
        ),
      );
      try {
        await api.signUp(name: 'An', email: 'a@b.test', password: '12345678');
      } on AuthException catch (exception) {
        return exception.error;
      }
      fail('expected an error');
    }

    expect(
      await errorFor('USER_ALREADY_EXISTS_USE_ANOTHER_EMAIL'),
      AuthError.emailTaken,
    );
    expect(await errorFor('INVALID_EMAIL'), AuthError.invalidInput);
  });
}
