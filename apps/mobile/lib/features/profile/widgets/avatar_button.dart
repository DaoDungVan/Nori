import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../../nutrition/meal_photos.dart';
import '../../nutrition/photo_picker.dart';
import '../storage/avatar_storage.dart';

enum _Choice { camera, gallery, remove }

/// The person's own picture. Tapping it takes, picks or removes one.
class AvatarButton extends StatefulWidget {
  const AvatarButton({
    required this.userId,
    required this.name,
    this.picker = const PhotoPicker(),
    super.key,
  });

  final String userId;
  final String name;
  final PhotoPicker picker;

  @override
  State<AvatarButton> createState() => _AvatarButtonState();
}

class _AvatarButtonState extends State<AvatarButton> {
  late final _storage = AvatarStorage(widget.userId);
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final bytes = await _storage.read();
    if (mounted) setState(() => _bytes = bytes);
  }

  Future<void> _open() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    void say(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));

    final choice = await showModalBottomSheet<_Choice>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (value, icon, label) in [
              if (widget.picker.hasCamera)
                (_Choice.camera, Icons.photo_camera_outlined, l10n.avatarTake),
              (_Choice.gallery, Icons.photo_library_outlined, l10n.photoChoose),
              if (_bytes != null)
                (_Choice.remove, Icons.delete_outline, l10n.photoRemove),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                onTap: () => Navigator.pop(context, value),
              ),
          ],
        ),
      ),
    );
    if (choice == null) return;

    Uint8List? bytes;
    if (choice != _Choice.remove) {
      try {
        bytes = await widget.picker.pick(
          camera: choice == _Choice.camera,
          maxSide: 512,
        );
      } on PlatformException {
        say(l10n.photoPickerFailed);
        return;
      }
      if (bytes == null) return;
      if (bytes.length > photoMaxBytes) {
        say(l10n.photoTooBig);
        return;
      }
    }
    await _storage.write(bytes);
    if (mounted) setState(() => _bytes = bytes);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bytes = _bytes;
    final initial = widget.name.trim().characters.take(1).toString();

    return Semantics(
      button: true,
      label: l10n.avatarChange,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: _open,
        child: Stack(
          children: [
            CircleAvatar(
              radius: 44,
              backgroundImage: bytes == null ? null : MemoryImage(bytes),
              child: bytes == null
                  ? Text(
                      initial.toUpperCase(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    )
                  : null,
            ),
            const Positioned(
              right: 0,
              bottom: 0,
              child: CircleAvatar(
                radius: 14,
                child: Icon(Icons.photo_camera_outlined, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
