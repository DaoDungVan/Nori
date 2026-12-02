import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../exercise/workout_view.dart';
import '../profile/profile_view.dart';
import 'day_controller.dart';
import 'today_view.dart';
import 'widgets/add_menu.dart';
import 'widgets/floating_tabs.dart';
import 'widgets/tab_stack.dart';

/// The signed-in app: today, training and the profile.
class HomePage extends StatefulWidget {
  const HomePage({
    required this.name,
    required this.api,
    required this.onSignOut,
    super.key,
  });

  final String name;
  final ApiClient api;
  final VoidCallback onSignOut;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  late final _day = DayController(widget.api, onUnauthorized: _signOut);
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_day.load());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The day may have changed while the app was in the background.
    if (state == AppLifecycleState.resumed) unawaited(_day.load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _day.dispose();
    super.dispose();
  }

  void _signOut() {
    if (!mounted) return;
    // Sheets and dialogs opened from here must not outlive the session.
    Navigator.of(context).popUntil((route) => route.isFirst);
    widget.onSignOut();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        // The tabs float, so the content runs underneath them.
        extendBody: true,
        body: ListenableBuilder(
          listenable: _day,
          builder: (context, _) => TabStack(
            index: _tab,
            pages: [
              TodayView(day: _day, onShowBody: () => setState(() => _tab = 1)),
              WorkoutView(day: _day),
              ProfileView(name: widget.name, day: _day, onSignOut: _signOut),
            ],
          ),
        ),
        bottomNavigationBar: FloatingTabs(
          selected: _tab,
          onSelect: (tab) => setState(() => _tab = tab),
          addLabel: l10n.add,
          onAdd: () => unawaited(showAddMenu(context, _day)),
          tabs: [
            (
              icon: Icons.eco_outlined,
              selectedIcon: Icons.eco,
              label: l10n.tabToday,
            ),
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
          ],
        ),
      ),
    );
  }
}
