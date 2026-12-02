import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/breakpoints.dart';
import '../../widgets/form_sheet.dart';
import '../exercise/widgets/exercise_form.dart';
import '../exercise/workout_view.dart';
import '../nutrition/over_target.dart';
import '../nutrition/widgets/meal_form.dart';
import '../profile/profile_view.dart';
import '../training/training_controller.dart';
import '../wellbeing/wellbeing_controller.dart';
import 'day_controller.dart';
import 'today_view.dart';
import 'widgets/add_menu.dart';
import 'widgets/floating_tabs.dart';
import 'widgets/side_nav.dart';
import 'widgets/tab_stack.dart';
import 'widgets/today/over_notice.dart';

/// The signed-in app: today, training and the profile. A wide window gets
/// side navigation, a narrow one the floating tabs.
class HomePage extends StatefulWidget {
  const HomePage({
    required this.name,
    required this.api,
    required this.onSignOut,
    this.userId = '',
    super.key,
  });

  final String name;
  final ApiClient api;
  final VoidCallback onSignOut;
  final String userId;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  late final _day = DayController(widget.api, onUnauthorized: _signOut);
  late final WellbeingController _wellbeing;
  late final _training = TrainingController(widget.userId)..load();
  int _tab = 0;

  /// How far over today was when last seen; null until it has loaded.
  OverLevel? _over;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _day.addListener(_watchTarget);
    // Before the first load, which it follows.
    _wellbeing = WellbeingController(
      widget.api,
      day: _day,
      onUnauthorized: _signOut,
    );
    unawaited(_day.load());
  }

  /// Warns when today has just reached the highest step, not every time it is
  /// opened in that state.
  void _watchTarget() {
    if (!_day.loaded || !_day.isToday || _day.error != null) return;
    final target = _day.goal?.dailyCalorieTargetKcal;
    final over = _day.eatenKcal - _day.burnedKcal - (target ?? 0);
    final level = overLevel(over: over, target: target);
    final before = _over;
    _over = level;
    if (before == null || before == level || level != OverLevel.high) return;
    // After the sheet that saved the change has closed.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(showOverDialog(context, over));
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Coming back to the app or the browser tab: another device may have
    // added records, or the day may have changed.
    if (state == AppLifecycleState.resumed) unawaited(_day.load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _training.dispose();
    _wellbeing.dispose();
    _day.dispose();
    super.dispose();
  }

  void _signOut() {
    if (!mounted) return;
    // Sheets and dialogs opened from here must not outlive the session.
    Navigator.of(context).popUntil((route) => route.isFirst);
    widget.onSignOut();
  }

  void _select(int tab) => setState(() => _tab = tab);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wide = Breakpoints.isWide(context);
    final tabs = <FloatingTab>[
      (icon: Icons.eco_outlined, selectedIcon: Icons.eco, label: l10n.tabToday),
      (
        icon: Icons.fitness_center,
        selectedIcon: Icons.fitness_center,
        label: l10n.tabWorkout,
      ),
      (
        icon: Icons.person_outline,
        selectedIcon: Icons.person,
        label: l10n.profileTitle,
      ),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        // The tabs float, so the content runs underneath them.
        extendBody: true,
        body: Row(
          // The side navigation and the pages fill the height of the window.
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (wide)
              SideNav(
                tabs: tabs,
                selected: _tab,
                onSelect: _select,
                onAddMeal: () =>
                    unawaited(showFormSheet(context, MealForm(day: _day))),
                onAddWorkout: () =>
                    unawaited(showFormSheet(context, ExerciseForm(day: _day))),
              ),
            Expanded(
              // Keyed, so that resizing the window keeps the pages.
              key: const ValueKey('pages'),
              child: ListenableBuilder(
                listenable: _day,
                builder: (context, _) => TabStack(
                  index: _tab,
                  pages: [
                    TodayView(
                      name: widget.name,
                      day: _day,
                      wellbeing: _wellbeing,
                      onShowBody: () => _select(1),
                    ),
                    WorkoutView(
                      day: _day,
                      training: _training,
                      api: widget.api,
                      wellbeing: _wellbeing,
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: Breakpoints.column,
                        ),
                        child: ProfileView(
                          name: widget.name,
                          api: widget.api,
                          day: _day,
                          onSignOut: _signOut,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: wide
            ? null
            : FloatingTabs(
                selected: _tab,
                onSelect: _select,
                addLabel: l10n.add,
                onAdd: () => unawaited(showAddMenu(context, _day)),
                tabs: tabs,
              ),
      ),
    );
  }
}
