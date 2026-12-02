import 'package:intl/intl.dart';

import '../api/api_client.dart';
import '../l10n/app_localizations.dart';

/// 1240 as "1.240".
String formatNumber(int value) =>
    NumberFormat.decimalPattern('vi').format(value);

String apiErrorText(AppLocalizations l10n, ApiError error) => switch (error) {
  ApiError.network => l10n.errorNetwork,
  ApiError.invalidInput => l10n.errorInvalidInput,
  ApiError.unauthorized || ApiError.server => l10n.errorServer,
};
