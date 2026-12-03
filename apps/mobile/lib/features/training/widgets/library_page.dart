import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/breakpoints.dart';
import '../../exercise/muscle_labels.dart';
import '../catalog/exercise_catalog.dart';
import '../catalog/exercise_text.dart';
import '../models/catalog_exercise.dart';
import '../training_controller.dart';
import 'exercise_page.dart';
import 'training_labels.dart';

/// Every exercise of the catalogue, filtered by kind or favourite.
class LibraryPage extends StatefulWidget {
  const LibraryPage({
    required this.training,
    required this.api,
    this.tired = false,
    super.key,
  });

  final TrainingController training;
  final ApiClient api;
  final bool tired;

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  /// Null shows every kind.
  ExerciseKind? _kind;
  bool _favouritesOnly = false;

  Widget _filter(String label, {ExerciseKind? kind, bool favourites = false}) =>
      ChoiceChip(
        label: Text(label),
        selected: _kind == kind && _favouritesOnly == favourites,
        onSelected: (_) => setState(() {
          _kind = kind;
          _favouritesOnly = favourites;
        }),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final training = widget.training;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.library)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.column),
          child: ListenableBuilder(
            listenable: training,
            builder: (context, _) {
              final shown = [
                for (final one in exerciseCatalog)
                  if ((_kind == null || one.kind == _kind) &&
                      (!_favouritesOnly ||
                          training.favourites.contains(one.id)))
                    one,
              ];
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  if (training.prefs?.needsAdvice ?? false)
                    Text(l10n.planBlocked),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _filter(l10n.libraryAll),
                      _filter(l10n.libraryFavourites, favourites: true),
                      for (final kind in ExerciseKind.values)
                        _filter(kindLabel(l10n, kind), kind: kind),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.librarySample,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  if (shown.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.libraryEmpty,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  for (final one in shown) _tile(context, one),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, CatalogExercise one) {
    final l10n = AppLocalizations.of(context);
    final training = widget.training;
    final liked = training.favourites.contains(one.id);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(exerciseText(l10n, one.id).$1),
      subtitle: Text(
        [for (final group in one.groups) muscleLabel(l10n, group)].join(', '),
      ),
      trailing: IconButton(
        tooltip: liked ? l10n.favouriteRemove : l10n.favouriteAdd,
        onPressed: () => training.toggleFavourite(one.id),
        icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
      ),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (context) => ExercisePage(
            training: training,
            exercise: one,
            api: widget.api,
            tired: widget.tired,
          ),
        ),
      ),
    );
  }
}
