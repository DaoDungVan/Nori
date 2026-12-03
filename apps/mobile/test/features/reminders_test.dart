import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/reminders/models/reminder.dart';
import 'package:nori/features/reminders/reminder_notifier.dart';
import 'package:nori/features/reminders/reminder_schedule.dart';
import 'package:nori/features/reminders/reminders.dart';
import 'package:nori/features/reminders/reminders_page.dart';
import 'package:nori/features/reminders/storage/reminder_storage.dart';
import 'package:nori/features/training/models/training_prefs.dart';
import 'package:nori/features/training/training_controller.dart';
import 'package:nori/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Phone implements ReminderNotifier {
  _Phone({this.supported = true, this.allows = true});

  @override
  final bool supported;
  final bool allows;
  List<Notice> scheduled = [];

  @override
  Future<bool> askPermission() async => allows;

  @override
  Future<void> replace(List<Notice> notices) async => scheduled = notices;

  @override
  Future<void> cancelAll() async => scheduled = [];
}

Future<void> _open(WidgetTester tester, _Phone phone) async {
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('vi'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: RemindersPage(
        userId: 'u1',
        reminders: Reminders(notifier: phone),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('plans a workout on each training day and a weigh-in on Sunday', () {
    final planned = planReminders(const ReminderSettings().turnAll(true), [
      1,
      4,
    ]);

    expect(
      [
        for (final one in planned)
          if (one.kind == ReminderKind.workout) one.weekday,
      ],
      [1, 4],
    );
    expect(
      planned.singleWhere((one) => one.kind == ReminderKind.weigh).weekday,
      DateTime.sunday,
    );
    expect(planned.map((one) => one.id).toSet(), hasLength(planned.length));
  });

  test('the next time is later today, tomorrow or next week', () {
    final thursday = DateTime(2026, 12, 3, 12);
    DateTime next(int hour, [int? weekday]) => nextTime(
      thursday,
      PlannedReminder(ReminderKind.workout, hour, 0, weekday: weekday),
    );

    expect(next(17), DateTime(2026, 12, 3, 17));
    expect(next(8), DateTime(2026, 12, 4, 8));
    expect(next(8, DateTime.thursday), DateTime(2026, 12, 10, 8));
    expect(next(8, DateTime.monday), DateTime(2026, 12, 7, 8));
  });

  test('a long absence is reminded once each, further away', () {
    final planned = planReminders(
      const ReminderSettings().change(
        ReminderKind.comeBack,
        const Reminder(on: true, hour: 19, minute: 0),
      ),
      const [],
    );

    expect(
      [for (final one in planned) nextTime(DateTime(2026, 12, 3, 22), one)],
      [
        DateTime(2026, 12, 5, 19),
        DateTime(2026, 12, 8, 19),
        DateTime(2026, 12, 13, 19),
      ],
    );
  });

  test('no workout is reminded where a professional comes first', () {
    const prefs = TrainingPrefs(
      experience: Experience.starting,
      days: 3,
      places: {},
      needsAdvice: true,
    );

    expect(Reminders.workoutDays(prefs), isEmpty);
  });

  test('changing the training days moves the workout reminder', () async {
    await const ReminderStorage('u1').write(
      const ReminderSettings().change(
        ReminderKind.workout,
        const Reminder(on: true, hour: 18, minute: 0),
      ),
    );
    final phone = _Phone();
    final reminders = Reminders(notifier: phone);
    await reminders.sync('u1');
    expect(phone.scheduled, hasLength(2));

    final training = TrainingController('u1');
    await training.savePrefs(
      const TrainingPrefs(
        experience: Experience.regular,
        days: 4,
        places: {},
        needsAdvice: false,
      ),
    );
    await reminders.sync('u1');
    expect(phone.scheduled, hasLength(4));

    await reminders.clear('u1');
    expect(phone.scheduled, isEmpty);
    training.dispose();
  });

  testWidgets('one switch turns everything on and keeps it', (tester) async {
    final phone = _Phone();
    await _open(tester, phone);

    await tester.tap(find.text('Bật tất cả'));
    await tester.pumpAndSettle();

    expect((await const ReminderStorage('u1').read())!.allOn, isTrue);
    // Two training days, three "long time" ones and one of each other kind.
    expect(phone.scheduled, hasLength(12));
  });

  testWidgets('stays off where notifications are not allowed', (tester) async {
    final phone = _Phone(allows: false);
    await _open(tester, phone);

    await tester.tap(find.text('Bật tất cả'));
    await tester.pumpAndSettle();

    expect(find.textContaining('chưa được phép'), findsOneWidget);
    expect(phone.scheduled, isEmpty);
    expect(await const ReminderStorage('u1').read(), isNull);
  });

  testWidgets('says reminders need a phone and cannot be switched', (
    tester,
  ) async {
    await _open(tester, _Phone(supported: false));

    expect(find.textContaining('chỉ chạy trên điện thoại'), findsOneWidget);
    expect(
      tester.widgetList<Switch>(find.byType(Switch)),
      everyElement(
        isA<Switch>().having((one) => one.onChanged, 'onChanged', isNull),
      ),
    );
  });
}
