import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../meal_photos.dart';

/// The picture of a saved meal in a list, with [fallback] until it is there.
class MealThumb extends StatelessWidget {
  const MealThumb({
    required this.photos,
    required this.mealId,
    required this.fallback,
    this.size = 44,
    super.key,
  });

  final MealPhotos photos;
  final String mealId;
  final Widget fallback;
  final double size;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: photos.read(mealId),
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes == null) return fallback;
        return ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.memory(
            bytes,
            width: size,
            height: size,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            semanticLabel: AppLocalizations.of(context).photoOfMeal,
            errorBuilder: (_, _, _) => fallback,
          ),
        );
      },
    );
  }
}
