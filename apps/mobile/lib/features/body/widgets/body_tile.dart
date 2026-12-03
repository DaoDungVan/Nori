import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/display_text.dart';
import '../../../widgets/soft_card.dart';
import '../body_api.dart';
import '../body_setup_page.dart';

/// The profile row that opens the measurements again.
class BodyTile extends StatelessWidget {
  const BodyTile({
    required this.api,
    required this.onChanged,
    this.userId = '',
    super.key,
  });

  final ApiClient api;
  final String userId;

  /// Called after the page closes: the target may have changed.
  final VoidCallback onChanged;

  Future<void> _open(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      final profile = await BodyApi(api).profile();
      await navigator.push(
        MaterialPageRoute<void>(
          builder: (context) => BodySetupPage(
            api: api,
            userId: userId,
            initial: profile,
            onDone: () => Navigator.of(context).pop(),
          ),
        ),
      );
      onChanged();
    } on ApiException catch (exception) {
      messenger.showSnackBar(
        SnackBar(content: Text(apiErrorText(l10n, exception.error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SoftCard(
      child: ListTile(
        title: Text(l10n.bodyTileTitle),
        subtitle: Text(l10n.bodyTileHint),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _open(context),
      ),
    );
  }
}
