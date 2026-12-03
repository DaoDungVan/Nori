import '../../../l10n/app_localizations.dart';
import 'body_profile.dart';

/// What has to be confirmed before a target is set. Age is only asked when the
/// birth year leaves it open, and pregnancy only of women.
String goalConfirmText(AppLocalizations l10n, BodyInput? input) {
  if (input == null) return l10n.goalConfirm;
  final female = input.sex == Sex.female;
  if (DateTime.now().year - input.birthYear <= 18) {
    return female ? l10n.goalConfirm : l10n.goalConfirmMaleAge;
  }
  return female ? l10n.goalConfirmFemale : l10n.goalConfirmMale;
}
