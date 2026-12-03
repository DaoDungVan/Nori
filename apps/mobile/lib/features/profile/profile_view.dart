import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/confirm_dialog.dart';
import '../../widgets/display_text.dart';
import '../../widgets/form_sheet.dart';
import '../../widgets/mascot/nori_mascot.dart';
import '../../widgets/screen_header.dart';
import '../../widgets/soft_card.dart';
import '../body/widgets/body_tile.dart';
import '../home/day_controller.dart';
import '../nutrition/widgets/goal_form.dart';
import '../reminders/reminders_page.dart';
import '../settings/theme_controller.dart';
import '../settings/theme_picker.dart';
import 'widgets/avatar_button.dart';

/// The third tab: who is signed in, the calorie goal and signing out.
class ProfileView extends StatelessWidget {
  const ProfileView({
    required this.name,
    required this.api,
    required this.day,
    required this.onSignOut,
    this.userId = '',
    super.key,
  });

  final String name;
  final ApiClient api;
  final DayController day;
  final VoidCallback onSignOut;
  final String userId;

  Future<void> _signOut(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final agreed = await confirm(
      context,
      question: l10n.signOutQuestion,
      action: l10n.signOut,
    );
    if (agreed) onSignOut();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final below = MediaQuery.paddingOf(context).bottom;
    final target = day.goal?.dailyCalorieTargetKcal;
    final error = day.error;
    final look = ThemeScope.maybeOf(context);

    // Not tied to the data having loaded: signing out must always work.
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + below),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScreenHeader(eyebrow: l10n.appTitle, title: l10n.profileTitle),
            const SizedBox(height: 16),
            Center(child: NoriMascot(label: l10n.mascotLabel, size: 140)),
            const SizedBox(height: 8),
            Center(
              child: AvatarButton(userId: userId, name: name),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            BodyTile(api: api, userId: userId, onChanged: day.load),
            const SizedBox(height: 8),
            SoftCard(
              child: ListTile(
                title: Text(l10n.goalTitle),
                subtitle: Text(
                  !day.loaded
                      ? '—'
                      : target == null
                      ? l10n.goalNone
                      : l10n.kcalValue(formatNumber(target)),
                ),
                trailing: const Icon(Icons.chevron_right),
                enabled: day.loaded,
                onTap: () => showFormSheet(context, GoalForm(day: day)),
              ),
            ),
            const SizedBox(height: 8),
            SoftCard(
              child: ListTile(
                title: Text(l10n.remindersTitle),
                subtitle: Text(l10n.remindersEntry),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RemindersPage(userId: userId),
                  ),
                ),
              ),
            ),
            if (error != null) ...[
              const SizedBox(height: 8),
              Text(apiErrorText(l10n, error), textAlign: TextAlign.center),
              TextButton(onPressed: day.load, child: Text(l10n.retry)),
            ],
            if (look != null) ...[
              const SizedBox(height: 12),
              ThemePicker(controller: look),
            ],
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () => _signOut(context),
              child: Text(l10n.signOut),
            ),
          ],
        ),
      ),
    );
  }
}
