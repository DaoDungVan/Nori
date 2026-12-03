import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../meal_photos.dart';
import '../models/meal_guess.dart';
import '../nutrition_api.dart';
import '../photo_picker.dart';
import 'guess_list.dart';

enum _Problem { picker, tooBig, estimate }

/// The picture of a meal. A new one is estimated at once where the server
/// offers it, so nothing has to be typed.
class MealPhotoField extends StatefulWidget {
  const MealPhotoField({
    required this.client,
    required this.photos,
    required this.onChanged,
    required this.onGuess,
    this.savedFor,
    this.picker = const PhotoPicker(),
    super.key,
  });

  final ApiClient client;
  final MealPhotos photos;

  /// The new picture, or null when the picture was removed.
  final ValueChanged<Uint8List?> onChanged;
  final void Function(String name, int kcal) onGuess;

  /// The meal whose saved picture is shown to begin with.
  final String? savedFor;
  final PhotoPicker picker;

  @override
  State<MealPhotoField> createState() => _MealPhotoFieldState();
}

class _MealPhotoFieldState extends State<MealPhotoField> {
  Uint8List? _bytes;
  bool _offered = false;
  bool _busy = false;
  _Problem? _problem;
  List<MealGuess>? _guesses;

  @override
  void initState() {
    super.initState();
    unawaited(_check());
    unawaited(_loadSaved());
  }

  Future<void> _check() async {
    try {
      final offered = await NutritionApi(widget.client).canEstimate();
      if (mounted) setState(() => _offered = offered);
    } on ApiException {
      return;
    }
  }

  Future<void> _loadSaved() async {
    final id = widget.savedFor;
    if (id == null) return;
    final saved = await widget.photos.read(id);
    if (mounted && _bytes == null) setState(() => _bytes = saved);
  }

  Future<void> _pick({required bool camera}) async {
    setState(() => _problem = null);
    final Uint8List? bytes;
    try {
      bytes = await widget.picker.pick(camera: camera);
    } on PlatformException {
      if (mounted) setState(() => _problem = _Problem.picker);
      return;
    }
    if (bytes == null || !mounted) return;
    if (bytes.length > photoMaxBytes) {
      setState(() => _problem = _Problem.tooBig);
      return;
    }
    setState(() {
      _bytes = bytes;
      _guesses = null;
    });
    widget.onChanged(bytes);
    if (_offered) await _estimate(bytes);
  }

  Future<void> _estimate(Uint8List bytes) async {
    setState(() => _busy = true);
    try {
      final guesses = await widget.photos.estimate(bytes);
      // The picture may have been changed while this one was looked at.
      if (!mounted || !identical(bytes, _bytes)) return;
      applyGuesses(guesses, widget.onGuess);
      setState(() => _guesses = guesses);
    } on ApiException {
      if (mounted) setState(() => _problem = _Problem.estimate);
    }
    if (mounted) setState(() => _busy = false);
  }

  void _remove() {
    setState(() {
      _bytes = null;
      _guesses = null;
      _problem = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final bytes = _bytes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        if (bytes != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
              bytes,
              height: 160,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              semanticLabel: l10n.photoOfMeal,
              errorBuilder: (_, _, _) => Text(l10n.photoUnreadable),
            ),
          ),
          TextButton(onPressed: _remove, child: Text(l10n.photoRemove)),
        ],
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            if (widget.picker.hasCamera)
              FilledButton.tonalIcon(
                onPressed: _busy ? null : () => _pick(camera: true),
                icon: const Icon(Icons.photo_camera_outlined),
                label: Text(l10n.photoTake),
              ),
            OutlinedButton.icon(
              onPressed: _busy ? null : () => _pick(camera: false),
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(l10n.photoChoose),
            ),
          ],
        ),
        // Said before a picture is chosen, because choosing sends it.
        if (_offered) Text(l10n.photoPrivacy, style: theme.textTheme.bodySmall),
        if (_busy) ...[
          const LinearProgressIndicator(),
          Text(l10n.photoLooking),
        ],
        if (_problem case final problem?)
          Text(switch (problem) {
            _Problem.picker => l10n.photoPickerFailed,
            _Problem.tooBig => l10n.photoTooBig,
            _Problem.estimate => l10n.aiMealFailed,
          }, style: TextStyle(color: theme.colorScheme.error)),
        if (_guesses case final guesses?)
          GuessList(guesses: guesses, nothing: l10n.photoNothing),
        const Divider(),
      ],
    );
  }
}
