import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/api/api_client.dart';
import 'package:nori/features/profile/storage/avatar_storage.dart';
import 'package:nori/features/settings/storage/theme_storage.dart';
import 'package:nori/features/sync/account_sync.dart';
import 'package:nori/features/training/storage/favourites_storage.dart';
import 'package:nori/features/training/storage/plan_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home/fake_server.dart';

AccountSync _sync(FakeServer server) =>
    AccountSync(ApiClient(token: 'token-1', client: server.client), 'u1');

/// Lets the sends that follow a write finish.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 20));

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(AccountSync.stop);

  test('a reinstall gets back what was written before it', () async {
    final server = FakeServer();
    _sync(server).start();
    await const FavouritesStorage('u1').write({3, 7});
    await const PlanStorage('u1')
        .write(const DayPlan(day: '2026-12-03', items: {3: 2}));
    await const ThemeStorage().write(ThemeMode.dark);
    await const AvatarStorage('u1').write(Uint8List.fromList([1, 2, 3]));
    await _settle();
    expect(server.settings.keys, {'favourites', 'plan', 'theme', 'avatar'});

    SharedPreferences.setMockInitialValues({});
    await _sync(server).restore();

    expect(await const FavouritesStorage('u1').read(), {3, 7});
    expect((await const PlanStorage('u1').read()).items, {3: 2});
    expect(await const ThemeStorage().read(), ThemeMode.dark);
    expect(await const AvatarStorage('u1').read(), [1, 2, 3]);
  });

  test('sends what only the device has, such as from before', () async {
    await const FavouritesStorage('u1').write({5});
    final server = FakeServer();

    await _sync(server).restore();

    expect(server.settings['favourites'], {
      'ids': [5],
    });
  });

  test('a change made offline is sent later and not overwritten', () async {
    final server = FakeServer()
      ..settings['favourites'] = {
        'ids': [1],
      }
      ..failWith = 500;
    final sync = _sync(server)..start();
    await const FavouritesStorage('u1').write({2});
    await _settle();

    server.failWith = null;
    await sync.restore();

    expect(server.settings['favourites'], {
      'ids': [2],
    });
    expect(await const FavouritesStorage('u1').read(), {2});
  });

  test('removing the picture removes it for the account', () async {
    final server = FakeServer()..settings['avatar'] = {'image': 'AQID'};
    final sync = _sync(server)..start();
    await sync.restore();

    await const AvatarStorage('u1').write(null);
    await _settle();

    expect(server.settings, isEmpty);
  });
}
