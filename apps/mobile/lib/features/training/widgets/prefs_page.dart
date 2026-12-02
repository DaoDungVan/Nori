import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/breakpoints.dart';
import '../../../widgets/choice_field.dart';
import '../models/catalog_exercise.dart';
import '../models/training_prefs.dart';
import '../training_controller.dart';
import 'multi_chips.dart';
import 'training_labels.dart';

/// The questions the schedule is built from.
class PrefsPage extends StatefulWidget {
  const PrefsPage({required this.training, super.key});

  final TrainingController training;

  @override
  State<PrefsPage> createState() => _PrefsPageState();
}

class _PrefsPageState extends State<PrefsPage> {
  final _form = GlobalKey<FormState>();
  late Experience? _experience = widget.training.prefs?.experience;
  late int? _days = widget.training.prefs?.days;
  late final _places = <Place>{...?widget.training.prefs?.places};
  late final _likes = <Activity>{...?widget.training.prefs?.likes};
  bool _placeMissing = false;
  late final _sore = <SoreArea>{...?widget.training.prefs?.sore};
  late bool? _needsAdvice = widget.training.prefs?.needsAdvice;

  void _pick<T>(Set<T> set, T value, bool picked) =>
      setState(() => picked ? set.add(value) : set.remove(value));

  Future<void> _save() async {
    final answered = _form.currentState!.validate();
    setState(() => _placeMissing = _places.isEmpty);
    if (!answered || _places.isEmpty) return;
    final navigator = Navigator.of(context);
    await widget.training.savePrefs(
      TrainingPrefs(
        experience: _experience!,
        days: _days!,
        places: _places,
        likes: _likes,
        sore: _sore,
        needsAdvice: _needsAdvice!,
      ),
    );
    if (mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.prefsTitle)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Breakpoints.column),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 20,
                children: [
                  ChoiceField<Experience>(
                    label: l10n.prefsExperience,
                    options: {
                      Experience.starting: l10n.expNew,
                      Experience.sometimes: l10n.expSometimes,
                      Experience.regular: l10n.expRegular,
                    },
                    value: _experience,
                    onChanged: (value) => setState(() => _experience = value),
                  ),
                  ChoiceField<int>(
                    label: l10n.prefsDays,
                    options: {
                      for (var days = 2; days <= 5; days++)
                        days: l10n.daysValue('$days'),
                    },
                    value: _days,
                    onChanged: (value) => setState(() => _days = value),
                  ),
                  MultiChips<Place>(
                    label: l10n.prefsPlace,
                    options: {
                      Place.home: l10n.placeHome,
                      Place.gym: l10n.placeGym,
                      Place.outdoor: l10n.placeOutdoor,
                    },
                    selected: _places,
                    onChanged: (value, picked) => setState(() {
                      _pick(_places, value, picked);
                      _placeMissing = false;
                    }),
                    error: _placeMissing ? l10n.prefsPlaceMissing : null,
                  ),
                  MultiChips<Activity>(
                    label: l10n.prefsLikes,
                    options: {
                      for (final one in Activity.values)
                        one: activityLabel(l10n, one),
                    },
                    selected: _likes,
                    onChanged: (value, picked) => _pick(_likes, value, picked),
                  ),
                  MultiChips<SoreArea>(
                    label: l10n.prefsSore,
                    options: {
                      for (final area in SoreArea.values)
                        area: soreLabel(l10n, area),
                    },
                    selected: _sore,
                    onChanged: (value, picked) => _pick(_sore, value, picked),
                  ),
                  ChoiceField<bool>(
                    label: l10n.prefsSafety,
                    options: {false: l10n.no, true: l10n.yes},
                    value: _needsAdvice,
                    onChanged: (value) => setState(() => _needsAdvice = value),
                  ),
                  Text(
                    l10n.prefsPrivacy,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  FilledButton(onPressed: _save, child: Text(l10n.save)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
