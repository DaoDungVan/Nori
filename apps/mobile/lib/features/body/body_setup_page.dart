import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/breakpoints.dart';
import '../../widgets/mascot/nori_mascot.dart';
import '../nutrition/models/nutrition_goal.dart';
import '../nutrition/nutrition_api.dart';
import 'body_api.dart';
import 'models/body_profile.dart';
import 'widgets/body_fields.dart';
import 'widgets/energy_result.dart';

/// Two steps: enter the measurements, then see the estimate and pick a target.
class BodySetupPage extends StatefulWidget {
  const BodySetupPage({
    required this.api,
    required this.onDone,
    this.initial,
    this.onSignOut,
    this.userId = '',
    super.key,
  });

  final ApiClient api;
  final VoidCallback onDone;

  /// Whose job label to remember on this device.
  final String userId;

  /// The measurements being changed. Null the first time.
  final BodyProfile? initial;

  /// Given on the first run, where there is no other way out of the account.
  final VoidCallback? onSignOut;

  @override
  State<BodySetupPage> createState() => _BodySetupPageState();
}

class _BodySetupPageState extends State<BodySetupPage> {
  late BodyInput? _entered = widget.initial?.input;
  EnergyEstimate? _estimate;
  int? _current;

  BodyApi get _body => BodyApi(widget.api);

  Future<void> _save(BodyInput input) async {
    final saved = await _body.save(input);
    final current = await _savedTarget();
    if (!mounted) return;
    setState(() {
      _current = current;
      _entered = saved.input;
      _estimate = saved.estimate;
    });
  }

  /// Only shown beside the new numbers, so a failure leaves it out.
  Future<int?> _savedTarget() async {
    try {
      return (await NutritionApi(widget.api).goal())?.dailyCalorieTargetKcal;
    } on ApiException {
      return null;
    }
  }

  Future<void> _delete() async {
    await _body.delete();
    if (mounted) widget.onDone();
  }

  Future<void> _useTarget(int kcal) async {
    await NutritionApi(widget.api)
        .setGoal(NutritionGoal(dailyCalorieTargetKcal: kcal));
    if (mounted) widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final estimate = _estimate;
    final signOut = widget.onSignOut;

    return Scaffold(
      appBar: signOut == null ? AppBar() : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Breakpoints.column),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  Center(child: NoriMascot(label: l10n.mascotLabel, size: 96)),
                  if (estimate == null)
                    BodyFields(
                      userId: widget.userId,
                      guess: _body.guessLevel,
                      initial: _entered,
                      onSubmit: _save,
                      onDelete: widget.initial == null ? null : _delete,
                    )
                  else
                    EnergyResult(
                      estimate: estimate,
                      input: _entered!,
                      current: _current,
                      onUse: _useTarget,
                      onLater: widget.onDone,
                      onBack: () => setState(() => _estimate = null),
                    ),
                  if (signOut != null)
                    TextButton(onPressed: signOut, child: Text(l10n.signOut)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
