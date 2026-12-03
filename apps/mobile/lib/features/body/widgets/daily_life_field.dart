import 'dart:async';

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/choice_field.dart';
import '../models/body_profile.dart';
import '../models/daily_job.dart';
import '../storage/job_storage.dart';
import 'other_job_field.dart';

/// Asks for a job; "other" lets the user describe it instead.
class DailyLifeField extends StatefulWidget {
  const DailyLifeField({
    required this.userId,
    required this.onChanged,
    required this.guess,
    required this.birthYear,
    this.initial,
    super.key,
  });

  final String userId;
  final Future<ActivityLevel?> Function(String text, int birthYear) guess;

  /// What the form above holds now, or null.
  final int? Function() birthYear;

  /// The level already saved, or null the first time.
  final ActivityLevel? initial;

  /// Null while no level follows from what is picked.
  final ValueChanged<ActivityLevel?> onChanged;

  @override
  State<DailyLifeField> createState() => _DailyLifeFieldState();
}

class _DailyLifeFieldState extends State<DailyLifeField> {
  DailyJob? _job;
  late ActivityLevel? _level = widget.initial;

  @override
  void initState() {
    super.initState();
    if (widget.initial != null) unawaited(_restore());
  }

  /// A label that no longer matches the saved level is not shown.
  Future<void> _restore() async {
    final saved = await JobStorage(widget.userId).read();
    if (!mounted || _job != null) return;
    final matches = saved != null && saved.level == widget.initial;
    setState(() => _job = matches ? saved : DailyJob.other);
  }

  void _pickJob(DailyJob job) {
    setState(() {
      _job = job;
      _level = job.level;
    });
    unawaited(JobStorage(widget.userId).write(job));
    widget.onChanged(_level);
  }

  void _pickLevel(ActivityLevel? level) {
    setState(() => _level = level);
    widget.onChanged(level);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final levels = {
      ActivityLevel.mostlySitting: l10n.activityMostlySitting,
      ActivityLevel.onFeet: l10n.activityOnFeet,
      ActivityLevel.physicalWork: l10n.activityPhysicalWork,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        ChoiceField<DailyJob>(
          label: l10n.bodyActivity,
          options: {
            DailyJob.student: l10n.dailyJobStudent,
            DailyJob.office: l10n.dailyJobOffice,
            DailyJob.driver: l10n.dailyJobDriver,
            DailyJob.sales: l10n.dailyJobSales,
            DailyJob.teacher: l10n.dailyJobTeacher,
            DailyJob.homemaker: l10n.dailyJobHome,
            DailyJob.builder: l10n.dailyJobBuilder,
            DailyJob.farmer: l10n.dailyJobFarmer,
            DailyJob.other: l10n.dailyJobOther,
          },
          value: _job,
          onChanged: _pickJob,
        ),
        if (_job == DailyJob.other)
          OtherJobField(
            levels: levels,
            level: _level,
            guess: widget.guess,
            birthYear: widget.birthYear,
            onLevel: _pickLevel,
          )
        else if (_job?.level case final level?)
          Text(
            l10n.dailyJobLevel(levels[level]!),
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}
