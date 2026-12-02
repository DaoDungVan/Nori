// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Nori';

  @override
  String get mascotLabel => 'Linh vật lá của Nori';

  @override
  String get homeEmptyTitle => 'Chưa có ghi nhận nào';

  @override
  String get homeEmptyBody =>
      'Các mục tâm trạng, ăn uống, giấc ngủ và vận động sẽ xuất hiện ở đây.';
}
