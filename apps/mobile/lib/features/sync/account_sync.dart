import 'dart:async';
import 'dart:convert';

import '../../api/api_client.dart';
import 'changes.dart';
import 'storage/device_settings_storage.dart';

/// Keeps the settings of the signed-in account on the server, so that they are
/// still there after a reinstall or on another phone. The device copy is what
/// the app reads; a change made without a network is sent later.
class AccountSync {
  AccountSync(this._client, String userId)
    : _device = DeviceSettingsStorage(userId);

  static const _wait = Duration(seconds: 30);

  final ApiClient _client;
  final DeviceSettingsStorage _device;
  Future<void> _last = Future.value();

  /// Sends what is written on this device from now on.
  void start() => Changes.listener = (setting) => unawaited(changed(setting));

  static void stop() => Changes.listener = null;

  /// One request at a time, so that the last change wins.
  Future<void> _inTurn(Future<void> Function() work) =>
      _last = _last.then((_) => work()).catchError((Object _) {});

  Future<void> changed(Setting setting) async {
    await _device.mark(setting, unsent: true);
    await _inTurn(() => _send(setting));
  }

  /// Takes what the server has, and gives it what only this device has.
  Future<void> restore() => _inTurn(() async {
    for (final setting in await _device.unsent()) {
      await _send(setting);
    }
    final body = await _client.get('settings');
    if (body case {'items': final Map<String, Object?> items}) {
      final unsent = await _device.unsent();
      for (final setting in Setting.values) {
        // A change the server has not had yet is newer than its copy.
        if (unsent.contains(setting)) continue;
        if (items[setting.key] case final Map<String, Object?> value) {
          await _device.write(setting, value);
        } else if (await _device.read(setting) != null) {
          await _send(setting);
        }
      }
    }
  });

  Future<void> _send(Setting setting) async {
    final value = await _device.read(setting);
    try {
      if (value == null) {
        await _client.delete('settings/${setting.key}');
      } else {
        await _client.put('settings/${setting.key}', value, timeout: _wait);
      }
    } on ApiException {
      // Stays marked as unsent and is tried again the next time.
      await _device.mark(setting, unsent: true);
      return;
    }
    // Written again meanwhile: the newer value is still to be sent.
    if (jsonEncode(await _device.read(setting)) == jsonEncode(value)) {
      await _device.mark(setting, unsent: false);
    }
  }
}
