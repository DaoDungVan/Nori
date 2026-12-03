import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('vi')];

  /// No description provided for @appTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nori'**
  String get appTitle;

  /// No description provided for @mascotLabel.
  ///
  /// In vi, this message translates to:
  /// **'Linh vật lá của Nori'**
  String get mascotLabel;

  /// No description provided for @hello.
  ///
  /// In vi, this message translates to:
  /// **'Chào bạn!'**
  String get hello;

  /// No description provided for @tabToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get tabToday;

  /// No description provided for @tabWorkout.
  ///
  /// In vi, this message translates to:
  /// **'Tập'**
  String get tabWorkout;

  /// No description provided for @profileTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ'**
  String get profileTitle;

  /// No description provided for @yesterday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm qua'**
  String get yesterday;

  /// No description provided for @previousDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày trước'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày sau'**
  String get nextDay;

  /// No description provided for @add.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get add;

  /// No description provided for @noGoalCaption.
  ///
  /// In vi, this message translates to:
  /// **'chưa đặt mục tiêu'**
  String get noGoalCaption;

  /// No description provided for @insightToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn tập {groups}'**
  String insightToday(String groups);

  /// No description provided for @insightPast.
  ///
  /// In vi, this message translates to:
  /// **'Ngày này bạn tập {groups}'**
  String insightPast(String groups);

  /// No description provided for @listAnd.
  ///
  /// In vi, this message translates to:
  /// **'{first} và {last}'**
  String listAnd(String first, String last);

  /// No description provided for @seeBody.
  ///
  /// In vi, this message translates to:
  /// **'Xem hình cơ'**
  String get seeBody;

  /// No description provided for @timelineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trong ngày'**
  String get timelineTitle;

  /// No description provided for @edit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get edit;

  /// No description provided for @editMealTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa bữa ăn'**
  String get editMealTitle;

  /// No description provided for @editWorkoutTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa buổi tập'**
  String get editWorkoutTitle;

  /// No description provided for @mealOfType.
  ///
  /// In vi, this message translates to:
  /// **'Bữa {type}'**
  String mealOfType(String type);

  /// No description provided for @detailCalories.
  ///
  /// In vi, this message translates to:
  /// **'Calo (ước tính)'**
  String get detailCalories;

  /// No description provided for @detailBurned.
  ///
  /// In vi, this message translates to:
  /// **'Calo tiêu hao (ước tính)'**
  String get detailBurned;

  /// No description provided for @detailDuration.
  ///
  /// In vi, this message translates to:
  /// **'Thời lượng'**
  String get detailDuration;

  /// No description provided for @detailMuscles.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm cơ'**
  String get detailMuscles;

  /// No description provided for @detailTime.
  ///
  /// In vi, this message translates to:
  /// **'Giờ'**
  String get detailTime;

  /// No description provided for @themeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện'**
  String get themeTitle;

  /// No description provided for @themeLight.
  ///
  /// In vi, this message translates to:
  /// **'Sáng'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In vi, this message translates to:
  /// **'Tối'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo hệ thống'**
  String get themeSystem;

  /// No description provided for @kcalLeft.
  ///
  /// In vi, this message translates to:
  /// **'kcal còn ăn được'**
  String get kcalLeft;

  /// No description provided for @kcalOver.
  ///
  /// In vi, this message translates to:
  /// **'kcal vượt mục tiêu'**
  String get kcalOver;

  /// No description provided for @estimateNote.
  ///
  /// In vi, this message translates to:
  /// **'Số calo là ước tính.'**
  String get estimateNote;

  /// No description provided for @kcalNotEntered.
  ///
  /// In vi, this message translates to:
  /// **'Chưa nhập calo'**
  String get kcalNotEntered;

  /// No description provided for @setGoal.
  ///
  /// In vi, this message translates to:
  /// **'Đặt mục tiêu calo'**
  String get setGoal;

  /// No description provided for @addMeal.
  ///
  /// In vi, this message translates to:
  /// **'Bữa ăn'**
  String get addMeal;

  /// No description provided for @addWorkout.
  ///
  /// In vi, this message translates to:
  /// **'Buổi tập'**
  String get addWorkout;

  /// No description provided for @workoutsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Buổi tập trong ngày'**
  String get workoutsTitle;

  /// No description provided for @kcalValue.
  ///
  /// In vi, this message translates to:
  /// **'{value} kcal'**
  String kcalValue(String value);

  /// No description provided for @minutesValue.
  ///
  /// In vi, this message translates to:
  /// **'{value} phút'**
  String minutesValue(int value);

  /// No description provided for @newMealTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm bữa ăn'**
  String get newMealTitle;

  /// No description provided for @mealNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Món ăn'**
  String get mealNameLabel;

  /// No description provided for @mealCaloriesLabel.
  ///
  /// In vi, this message translates to:
  /// **'Calo (kcal, ước tính)'**
  String get mealCaloriesLabel;

  /// No description provided for @mealBreakfast.
  ///
  /// In vi, this message translates to:
  /// **'Sáng'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In vi, this message translates to:
  /// **'Trưa'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In vi, this message translates to:
  /// **'Tối'**
  String get mealDinner;

  /// No description provided for @mealSnack.
  ///
  /// In vi, this message translates to:
  /// **'Phụ'**
  String get mealSnack;

  /// No description provided for @newWorkoutTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm buổi tập'**
  String get newWorkoutTitle;

  /// No description provided for @activityLabel.
  ///
  /// In vi, this message translates to:
  /// **'Bài tập'**
  String get activityLabel;

  /// No description provided for @durationLabel.
  ///
  /// In vi, this message translates to:
  /// **'Thời lượng (phút)'**
  String get durationLabel;

  /// No description provided for @burnedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Calo tiêu hao (ước tính, không bắt buộc)'**
  String get burnedLabel;

  /// No description provided for @muscleGroupsLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm cơ đã tập'**
  String get muscleGroupsLabel;

  /// No description provided for @muscleChest.
  ///
  /// In vi, this message translates to:
  /// **'Ngực'**
  String get muscleChest;

  /// No description provided for @muscleBack.
  ///
  /// In vi, this message translates to:
  /// **'Lưng'**
  String get muscleBack;

  /// No description provided for @muscleShoulders.
  ///
  /// In vi, this message translates to:
  /// **'Vai'**
  String get muscleShoulders;

  /// No description provided for @muscleArms.
  ///
  /// In vi, this message translates to:
  /// **'Tay'**
  String get muscleArms;

  /// No description provided for @muscleCore.
  ///
  /// In vi, this message translates to:
  /// **'Bụng'**
  String get muscleCore;

  /// No description provided for @muscleGlutes.
  ///
  /// In vi, this message translates to:
  /// **'Mông'**
  String get muscleGlutes;

  /// No description provided for @muscleLegs.
  ///
  /// In vi, this message translates to:
  /// **'Chân'**
  String get muscleLegs;

  /// No description provided for @goalTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mục tiêu calo mỗi ngày'**
  String get goalTitle;

  /// No description provided for @goalFieldLabel.
  ///
  /// In vi, this message translates to:
  /// **'Calo nạp (kcal)'**
  String get goalFieldLabel;

  /// No description provided for @goalConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đủ 18 tuổi, không mang thai và không có rối loạn ăn uống.'**
  String get goalConfirm;

  /// No description provided for @goalAdvice.
  ///
  /// In vi, this message translates to:
  /// **'Nếu chưa chắc, hãy hỏi người có chuyên môn trước khi đặt mục tiêu.'**
  String get goalAdvice;

  /// No description provided for @goalConfirmRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần xác nhận trước khi đặt mục tiêu.'**
  String get goalConfirmRequired;

  /// No description provided for @goalRemove.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ mục tiêu'**
  String get goalRemove;

  /// No description provided for @goalNone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đặt'**
  String get goalNone;

  /// No description provided for @save.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa'**
  String get delete;

  /// No description provided for @deleteQuestion.
  ///
  /// In vi, this message translates to:
  /// **'Xóa “{name}”?'**
  String deleteQuestion(String name);

  /// No description provided for @fieldRequired.
  ///
  /// In vi, this message translates to:
  /// **'Không được để trống.'**
  String get fieldRequired;

  /// No description provided for @numberRange.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số từ {min} đến {max}.'**
  String numberRange(int min, int max);

  /// No description provided for @trainedToday.
  ///
  /// In vi, this message translates to:
  /// **'Đã tập: {groups}'**
  String trainedToday(String groups);

  /// No description provided for @trainedNone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ghi nhóm cơ nào trong ngày này.'**
  String get trainedNone;

  /// No description provided for @bodyFront.
  ///
  /// In vi, this message translates to:
  /// **'Trước'**
  String get bodyFront;

  /// No description provided for @bodyBack.
  ///
  /// In vi, this message translates to:
  /// **'Sau'**
  String get bodyBack;

  /// No description provided for @bodyNote.
  ///
  /// In vi, this message translates to:
  /// **'Hình minh họa theo nhóm cơ bạn chọn.'**
  String get bodyNote;

  /// No description provided for @workoutEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có buổi tập nào trong ngày này.'**
  String get workoutEmpty;

  /// No description provided for @signInTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng bạn trở lại'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn ăn gì, tập gì rồi?'**
  String get signInSubtitle;

  /// No description provided for @signUpTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mình là Nori'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi bữa ăn, buổi tập và calo mỗi ngày.'**
  String get signUpSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên gọi'**
  String get nameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get passwordLabel;

  /// No description provided for @showPassword.
  ///
  /// In vi, this message translates to:
  /// **'Hiện mật khẩu'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn mật khẩu'**
  String get hidePassword;

  /// No description provided for @signIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản'**
  String get signUp;

  /// No description provided for @signOut.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get signOut;

  /// No description provided for @signOutQuestion.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất khỏi thiết bị này?'**
  String get signOutQuestion;

  /// No description provided for @goToSignUp.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản? Tạo mới'**
  String get goToSignUp;

  /// No description provided for @goToSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đã có tài khoản? Đăng nhập'**
  String get goToSignIn;

  /// No description provided for @nameRequired.
  ///
  /// In vi, this message translates to:
  /// **'Nhập tên gọi của bạn.'**
  String get nameRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Email chưa đúng dạng.'**
  String get emailInvalid;

  /// No description provided for @passwordTooShort.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu cần ít nhất {length} ký tự.'**
  String passwordTooShort(int length);

  /// No description provided for @errorWrongCredentials.
  ///
  /// In vi, this message translates to:
  /// **'Email hoặc mật khẩu không đúng.'**
  String get errorWrongCredentials;

  /// No description provided for @errorEmailTaken.
  ///
  /// In vi, this message translates to:
  /// **'Email này đã có tài khoản. Hãy đăng nhập.'**
  String get errorEmailTaken;

  /// No description provided for @errorInvalidInput.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin chưa hợp lệ. Kiểm tra lại giúp Nori.'**
  String get errorInvalidInput;

  /// No description provided for @errorTooManyAttempts.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thử quá nhiều lần. Đợi một chút rồi thử lại.'**
  String get errorTooManyAttempts;

  /// No description provided for @errorNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được máy chủ. Kiểm tra mạng rồi thử lại.'**
  String get errorNetwork;

  /// No description provided for @errorServer.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ đang gặp lỗi. Thử lại sau.'**
  String get errorServer;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @greetingName.
  ///
  /// In vi, this message translates to:
  /// **'Chào {name}'**
  String greetingName(String name);

  /// No description provided for @mealsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bữa ăn'**
  String get mealsTitle;

  /// No description provided for @trainingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tập luyện'**
  String get trainingTitle;

  /// No description provided for @statTarget.
  ///
  /// In vi, this message translates to:
  /// **'Không ăn quá'**
  String get statTarget;

  /// No description provided for @statEaten.
  ///
  /// In vi, this message translates to:
  /// **'Đã ăn'**
  String get statEaten;

  /// No description provided for @statBurned.
  ///
  /// In vi, this message translates to:
  /// **'Tập đốt thêm'**
  String get statBurned;

  /// No description provided for @notLogged.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ghi'**
  String get notLogged;

  /// No description provided for @weekTitle.
  ///
  /// In vi, this message translates to:
  /// **'7 ngày qua'**
  String get weekTitle;

  /// No description provided for @weekUnit.
  ///
  /// In vi, this message translates to:
  /// **'Đã ăn (kcal)'**
  String get weekUnit;

  /// No description provided for @weekAverage.
  ///
  /// In vi, this message translates to:
  /// **'Trung bình {count} ngày trước đã ghi: {value} kcal'**
  String weekAverage(int count, String value);

  /// No description provided for @weekEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ghi ngày nào trước đó.'**
  String get weekEmpty;

  /// No description provided for @weekTarget.
  ///
  /// In vi, this message translates to:
  /// **'Vạch ngang: không ăn quá {value} kcal'**
  String weekTarget(String value);

  /// No description provided for @weekNoData.
  ///
  /// In vi, this message translates to:
  /// **'chưa ghi'**
  String get weekNoData;

  /// No description provided for @frequentTitle.
  ///
  /// In vi, this message translates to:
  /// **'Món bạn hay ăn'**
  String get frequentTitle;

  /// No description provided for @frequentCount.
  ///
  /// In vi, this message translates to:
  /// **'đã ghi {count} lần'**
  String frequentCount(int count);

  /// No description provided for @addedMeal.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm {name}'**
  String addedMeal(String name);

  /// No description provided for @sumGoal.
  ///
  /// In vi, this message translates to:
  /// **'{target} được ăn tối đa'**
  String sumGoal(String target);

  /// No description provided for @sumGoalWithWorkout.
  ///
  /// In vi, this message translates to:
  /// **'{target} được ăn tối đa + {burned} tập'**
  String sumGoalWithWorkout(String target, String burned);

  /// No description provided for @sumLine.
  ///
  /// In vi, this message translates to:
  /// **'{budget} − {eaten} đã ăn = {result}'**
  String sumLine(String budget, String eaten, String result);

  /// No description provided for @sumOverResult.
  ///
  /// In vi, this message translates to:
  /// **'vượt {over}'**
  String sumOverResult(String over);

  /// No description provided for @overSlightTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hơn mục tiêu một chút'**
  String get overSlightTitle;

  /// No description provided for @overClearTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hơn mục tiêu khá nhiều'**
  String get overClearTitle;

  /// No description provided for @overHighTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hơn mục tiêu rất nhiều'**
  String get overHighTitle;

  /// No description provided for @overAmount.
  ///
  /// In vi, this message translates to:
  /// **'Đã ăn hơn mục tiêu {over} kcal (ước tính).'**
  String overAmount(String over);

  /// No description provided for @overClearAdvice.
  ///
  /// In vi, this message translates to:
  /// **'Bạn xem lại các món đã ghi trong ngày nhé.'**
  String get overClearAdvice;

  /// No description provided for @overHighAdvice.
  ///
  /// In vi, this message translates to:
  /// **'Các bữa sau bạn cứ ăn như bình thường nhé. Nếu chuyện này hay lặp lại hoặc bạn thấy khó kiểm soát việc ăn, bạn có thể trao đổi với người có chuyên môn.'**
  String get overHighAdvice;

  /// No description provided for @understood.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiểu'**
  String get understood;

  /// No description provided for @wellbeingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tâm trạng và giấc ngủ'**
  String get wellbeingTitle;

  /// No description provided for @moodQuestionToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn thấy thế nào?'**
  String get moodQuestionToday;

  /// No description provided for @moodQuestionPast.
  ///
  /// In vi, this message translates to:
  /// **'Hôm đó bạn thấy thế nào?'**
  String get moodQuestionPast;

  /// No description provided for @mood1.
  ///
  /// In vi, this message translates to:
  /// **'Rất tệ'**
  String get mood1;

  /// No description provided for @mood2.
  ///
  /// In vi, this message translates to:
  /// **'Không vui'**
  String get mood2;

  /// No description provided for @mood3.
  ///
  /// In vi, this message translates to:
  /// **'Bình thường'**
  String get mood3;

  /// No description provided for @mood4.
  ///
  /// In vi, this message translates to:
  /// **'Vui'**
  String get mood4;

  /// No description provided for @mood5.
  ///
  /// In vi, this message translates to:
  /// **'Rất vui'**
  String get mood5;

  /// No description provided for @moodRemove.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tâm trạng'**
  String get moodRemove;

  /// No description provided for @moodRecord.
  ///
  /// In vi, this message translates to:
  /// **'Tâm trạng: {mood}'**
  String moodRecord(String mood);

  /// No description provided for @sleepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giấc ngủ'**
  String get sleepTitle;

  /// No description provided for @sleepEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ghi giấc ngủ'**
  String get sleepEmpty;

  /// No description provided for @sleepAdd.
  ///
  /// In vi, this message translates to:
  /// **'Ghi giấc ngủ'**
  String get sleepAdd;

  /// No description provided for @sleepEdit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get sleepEdit;

  /// No description provided for @sleepBedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giờ đi ngủ'**
  String get sleepBedLabel;

  /// No description provided for @sleepWakeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giờ thức dậy'**
  String get sleepWakeLabel;

  /// No description provided for @sleepQualityLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngủ thế nào?'**
  String get sleepQualityLabel;

  /// No description provided for @sleepSameTime.
  ///
  /// In vi, this message translates to:
  /// **'Giờ đi ngủ và giờ thức dậy phải khác nhau.'**
  String get sleepSameTime;

  /// No description provided for @sleepHours.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ'**
  String sleepHours(String hours);

  /// No description provided for @sleepHoursMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ {minutes} phút'**
  String sleepHoursMinutes(String hours, String minutes);

  /// No description provided for @quality1.
  ///
  /// In vi, this message translates to:
  /// **'Rất kém'**
  String get quality1;

  /// No description provided for @quality2.
  ///
  /// In vi, this message translates to:
  /// **'Kém'**
  String get quality2;

  /// No description provided for @quality3.
  ///
  /// In vi, this message translates to:
  /// **'Tạm được'**
  String get quality3;

  /// No description provided for @quality4.
  ///
  /// In vi, this message translates to:
  /// **'Ngon'**
  String get quality4;

  /// No description provided for @quality5.
  ///
  /// In vi, this message translates to:
  /// **'Rất ngon'**
  String get quality5;

  /// No description provided for @bodyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cho Nori biết về bạn'**
  String get bodyTitle;

  /// No description provided for @bodyIntro.
  ///
  /// In vi, this message translates to:
  /// **'Để ước tính mỗi ngày bạn đốt bao nhiêu calo. Bạn sửa hoặc xóa được ở tab Hồ sơ.'**
  String get bodyIntro;

  /// No description provided for @bodyHeight.
  ///
  /// In vi, this message translates to:
  /// **'Chiều cao (cm)'**
  String get bodyHeight;

  /// No description provided for @bodyWeight.
  ///
  /// In vi, this message translates to:
  /// **'Cân nặng (kg)'**
  String get bodyWeight;

  /// No description provided for @bodyBirthYear.
  ///
  /// In vi, this message translates to:
  /// **'Năm sinh'**
  String get bodyBirthYear;

  /// No description provided for @bodySex.
  ///
  /// In vi, this message translates to:
  /// **'Giới tính (công thức tính cần)'**
  String get bodySex;

  /// No description provided for @bodyFemale.
  ///
  /// In vi, this message translates to:
  /// **'Nữ'**
  String get bodyFemale;

  /// No description provided for @bodyMale.
  ///
  /// In vi, this message translates to:
  /// **'Nam'**
  String get bodyMale;

  /// No description provided for @bodyActivity.
  ///
  /// In vi, this message translates to:
  /// **'Một ngày bình thường, chưa tính buổi tập'**
  String get bodyActivity;

  /// No description provided for @activityMostlySitting.
  ///
  /// In vi, this message translates to:
  /// **'Ngồi là chính'**
  String get activityMostlySitting;

  /// No description provided for @activityOnFeet.
  ///
  /// In vi, this message translates to:
  /// **'Đứng, đi lại nhiều'**
  String get activityOnFeet;

  /// No description provided for @activityPhysicalWork.
  ///
  /// In vi, this message translates to:
  /// **'Làm việc tay chân'**
  String get activityPhysicalWork;

  /// No description provided for @bodyChooseOne.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chọn một mục nhé.'**
  String get bodyChooseOne;

  /// No description provided for @bodyCalculate.
  ///
  /// In vi, this message translates to:
  /// **'Tính cho tôi'**
  String get bodyCalculate;

  /// No description provided for @bodyTileTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chiều cao, cân nặng'**
  String get bodyTileTitle;

  /// No description provided for @bodyTileHint.
  ///
  /// In vi, this message translates to:
  /// **'Ước tính calo bạn đốt mỗi ngày'**
  String get bodyTileHint;

  /// No description provided for @bodyDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa số đo'**
  String get bodyDelete;

  /// No description provided for @energyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi ngày bạn đốt khoảng'**
  String get energyTitle;

  /// No description provided for @energyResting.
  ///
  /// In vi, this message translates to:
  /// **'Riêng lúc nghỉ khoảng {value} kcal. Buổi tập được cộng thêm khi bạn ghi.'**
  String energyResting(String value);

  /// No description provided for @energyChoose.
  ///
  /// In vi, this message translates to:
  /// **'Bạn muốn gì?'**
  String get energyChoose;

  /// No description provided for @energyLose.
  ///
  /// In vi, this message translates to:
  /// **'Giảm cân'**
  String get energyLose;

  /// No description provided for @energyMaintain.
  ///
  /// In vi, this message translates to:
  /// **'Giữ nguyên cân nặng'**
  String get energyMaintain;

  /// No description provided for @energyUpTo.
  ///
  /// In vi, this message translates to:
  /// **'Ăn tối đa {value} kcal mỗi ngày'**
  String energyUpTo(String value);

  /// No description provided for @energyUse.
  ///
  /// In vi, this message translates to:
  /// **'Dùng mốc này'**
  String get energyUse;

  /// No description provided for @energyLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get energyLater;

  /// No description provided for @energyEnter.
  ///
  /// In vi, this message translates to:
  /// **'Vào app'**
  String get energyEnter;

  /// No description provided for @energyBack.
  ///
  /// In vi, this message translates to:
  /// **'Sửa số đo'**
  String get energyBack;

  /// No description provided for @energyUnderAge.
  ///
  /// In vi, this message translates to:
  /// **'Công thức này dành cho người từ 18 tuổi, nên Nori không đặt mức calo cho bạn. Bạn vẫn ghi ăn, tập và ngủ như bình thường.'**
  String get energyUnderAge;

  /// No description provided for @energyUnderweight.
  ///
  /// In vi, this message translates to:
  /// **'Cân nặng đang thấp so với chiều cao, nên Nori không đề xuất giảm cân. Bạn có thể trao đổi với người có chuyên môn.'**
  String get energyUnderweight;

  /// No description provided for @energyNote.
  ///
  /// In vi, this message translates to:
  /// **'Đây là ước tính, không phải tư vấn y khoa.'**
  String get energyNote;

  /// No description provided for @exNameWalk.
  ///
  /// In vi, this message translates to:
  /// **'Đi bộ nhanh'**
  String get exNameWalk;

  /// No description provided for @exHowWalk.
  ///
  /// In vi, this message translates to:
  /// **'Đi nhanh hơn bình thường, vẫn nói chuyện được. Vai thả lỏng, tay đánh tự nhiên.'**
  String get exHowWalk;

  /// No description provided for @exNameRun.
  ///
  /// In vi, this message translates to:
  /// **'Chạy bộ'**
  String get exNameRun;

  /// No description provided for @exHowRun.
  ///
  /// In vi, this message translates to:
  /// **'Chạy chậm, đáp chân nhẹ ngay dưới người. Hụt hơi thì chuyển sang đi bộ rồi chạy tiếp.'**
  String get exHowRun;

  /// No description provided for @exNameCycle.
  ///
  /// In vi, this message translates to:
  /// **'Đạp xe ngoài trời'**
  String get exNameCycle;

  /// No description provided for @exHowCycle.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh yên để gối còn hơi cong khi bàn đạp ở thấp nhất. Đạp đều, không gồng vai.'**
  String get exHowCycle;

  /// No description provided for @exNameSwim.
  ///
  /// In vi, this message translates to:
  /// **'Bơi'**
  String get exNameSwim;

  /// No description provided for @exHowSwim.
  ///
  /// In vi, this message translates to:
  /// **'Bơi đều với kiểu bạn quen, nghỉ ở thành bể khi cần. Chỉ bơi ở nơi an toàn.'**
  String get exHowSwim;

  /// No description provided for @exNameMarch.
  ///
  /// In vi, this message translates to:
  /// **'Đi bộ tại chỗ'**
  String get exNameMarch;

  /// No description provided for @exHowMarch.
  ///
  /// In vi, this message translates to:
  /// **'Nâng gối vừa phải, đánh tay theo nhịp. Giữ lưng thẳng.'**
  String get exHowMarch;

  /// No description provided for @exNameJumpRope.
  ///
  /// In vi, this message translates to:
  /// **'Nhảy dây'**
  String get exNameJumpRope;

  /// No description provided for @exHowJumpRope.
  ///
  /// In vi, this message translates to:
  /// **'Nhảy thấp, quay dây bằng cổ tay, tiếp đất bằng nửa trước bàn chân.'**
  String get exHowJumpRope;

  /// No description provided for @exNameStairs.
  ///
  /// In vi, this message translates to:
  /// **'Leo cầu thang'**
  String get exNameStairs;

  /// No description provided for @exHowStairs.
  ///
  /// In vi, this message translates to:
  /// **'Bước cả bàn chân lên bậc, vịn tay nếu cần, đi xuống chậm.'**
  String get exHowStairs;

  /// No description provided for @exNamePushUp.
  ///
  /// In vi, this message translates to:
  /// **'Hít đất'**
  String get exNamePushUp;

  /// No description provided for @exHowPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Tay rộng hơn vai một chút, thân thẳng từ đầu đến gót. Hạ ngực gần sàn rồi đẩy lên.'**
  String get exHowPushUp;

  /// No description provided for @exNameKneePushUp.
  ///
  /// In vi, this message translates to:
  /// **'Hít đất quỳ gối'**
  String get exNameKneePushUp;

  /// No description provided for @exHowKneePushUp.
  ///
  /// In vi, this message translates to:
  /// **'Như hít đất nhưng đầu gối chạm sàn, hông không đẩy cao.'**
  String get exHowKneePushUp;

  /// No description provided for @exNameSquat.
  ///
  /// In vi, this message translates to:
  /// **'Squat'**
  String get exNameSquat;

  /// No description provided for @exHowSquat.
  ///
  /// In vi, this message translates to:
  /// **'Chân rộng bằng vai, đẩy hông ra sau như ngồi xuống ghế, gối đi theo hướng mũi chân.'**
  String get exHowSquat;

  /// No description provided for @exNameGluteBridge.
  ///
  /// In vi, this message translates to:
  /// **'Cầu mông'**
  String get exNameGluteBridge;

  /// No description provided for @exHowGluteBridge.
  ///
  /// In vi, this message translates to:
  /// **'Nằm ngửa, co gối, đẩy hông lên đến khi vai, hông, gối thẳng hàng rồi hạ chậm.'**
  String get exHowGluteBridge;

  /// No description provided for @exNamePlank.
  ///
  /// In vi, this message translates to:
  /// **'Plank'**
  String get exNamePlank;

  /// No description provided for @exHowPlank.
  ///
  /// In vi, this message translates to:
  /// **'Chống khuỷu tay dưới vai, siết bụng và mông, không võng lưng. Thở đều.'**
  String get exHowPlank;

  /// No description provided for @exNameLunge.
  ///
  /// In vi, this message translates to:
  /// **'Lunge (chùng chân)'**
  String get exNameLunge;

  /// No description provided for @exHowLunge.
  ///
  /// In vi, this message translates to:
  /// **'Bước một chân lên, hạ gối sau gần sàn, thân thẳng. Đổi chân.'**
  String get exHowLunge;

  /// No description provided for @exNameCrunch.
  ///
  /// In vi, this message translates to:
  /// **'Gập bụng'**
  String get exNameCrunch;

  /// No description provided for @exHowCrunch.
  ///
  /// In vi, this message translates to:
  /// **'Nằm co gối, nâng vai khỏi sàn bằng cơ bụng, không kéo cổ bằng tay.'**
  String get exHowCrunch;

  /// No description provided for @exNameBirdDog.
  ///
  /// In vi, this message translates to:
  /// **'Chim chó (bird dog)'**
  String get exNameBirdDog;

  /// No description provided for @exHowBirdDog.
  ///
  /// In vi, this message translates to:
  /// **'Quỳ chống tay, duỗi tay này cùng chân kia, giữ hông không xoay. Đổi bên.'**
  String get exHowBirdDog;

  /// No description provided for @exNameSuperman.
  ///
  /// In vi, this message translates to:
  /// **'Superman'**
  String get exNameSuperman;

  /// No description provided for @exHowSuperman.
  ///
  /// In vi, this message translates to:
  /// **'Nằm sấp, nâng nhẹ ngực và chân khỏi sàn, giữ một nhịp rồi hạ.'**
  String get exHowSuperman;

  /// No description provided for @exNameChairDip.
  ///
  /// In vi, this message translates to:
  /// **'Chống đẩy sau với ghế'**
  String get exNameChairDip;

  /// No description provided for @exHowChairDip.
  ///
  /// In vi, this message translates to:
  /// **'Chống tay lên mép ghế chắc chắn, hạ người bằng khuỷu tay rồi đẩy lên.'**
  String get exHowChairDip;

  /// No description provided for @exNameBenchPress.
  ///
  /// In vi, this message translates to:
  /// **'Đẩy ngực'**
  String get exNameBenchPress;

  /// No description provided for @exHowBenchPress.
  ///
  /// In vi, this message translates to:
  /// **'Nằm trên ghế, hạ tạ về giữa ngực có kiểm soát rồi đẩy lên. Mới tập thì nhờ người đỡ.'**
  String get exHowBenchPress;

  /// No description provided for @exNameLatPulldown.
  ///
  /// In vi, this message translates to:
  /// **'Kéo xô'**
  String get exNameLatPulldown;

  /// No description provided for @exHowLatPulldown.
  ///
  /// In vi, this message translates to:
  /// **'Kéo thanh xuống trước ngực, kéo bằng lưng, không ngả người quá nhiều.'**
  String get exHowLatPulldown;

  /// No description provided for @exNameSeatedRow.
  ///
  /// In vi, this message translates to:
  /// **'Chèo cáp ngồi'**
  String get exNameSeatedRow;

  /// No description provided for @exHowSeatedRow.
  ///
  /// In vi, this message translates to:
  /// **'Ngồi thẳng lưng, kéo tay cầm về bụng, ép hai bả vai lại.'**
  String get exHowSeatedRow;

  /// No description provided for @exNameLegPress.
  ///
  /// In vi, this message translates to:
  /// **'Đạp đùi'**
  String get exNameLegPress;

  /// No description provided for @exHowLegPress.
  ///
  /// In vi, this message translates to:
  /// **'Lưng và hông áp ghế, đẩy bằng cả bàn chân, không khóa gối ở cuối.'**
  String get exHowLegPress;

  /// No description provided for @exNameDeadlift.
  ///
  /// In vi, this message translates to:
  /// **'Deadlift'**
  String get exNameDeadlift;

  /// No description provided for @exHowDeadlift.
  ///
  /// In vi, this message translates to:
  /// **'Lưng thẳng, tạ sát chân, đứng lên bằng hông và đùi. Học kỹ thuật với tạ nhẹ trước.'**
  String get exHowDeadlift;

  /// No description provided for @exNameShoulderPress.
  ///
  /// In vi, this message translates to:
  /// **'Đẩy vai'**
  String get exNameShoulderPress;

  /// No description provided for @exHowShoulderPress.
  ///
  /// In vi, this message translates to:
  /// **'Đẩy tạ từ ngang vai lên trên đầu, siết bụng, không ưỡn lưng.'**
  String get exHowShoulderPress;

  /// No description provided for @exNameBicepsCurl.
  ///
  /// In vi, this message translates to:
  /// **'Cuốn tạ tay trước'**
  String get exNameBicepsCurl;

  /// No description provided for @exHowBicepsCurl.
  ///
  /// In vi, this message translates to:
  /// **'Khuỷu tay giữ sát người, nâng tạ lên rồi hạ chậm.'**
  String get exHowBicepsCurl;

  /// No description provided for @exNameBadminton.
  ///
  /// In vi, this message translates to:
  /// **'Cầu lông'**
  String get exNameBadminton;

  /// No description provided for @exHowBadminton.
  ///
  /// In vi, this message translates to:
  /// **'Khởi động cổ chân, gối, vai trước khi chơi.'**
  String get exHowBadminton;

  /// No description provided for @exNameFootball.
  ///
  /// In vi, this message translates to:
  /// **'Đá bóng'**
  String get exNameFootball;

  /// No description provided for @exHowFootball.
  ///
  /// In vi, this message translates to:
  /// **'Khởi động kỹ, uống nước trong lúc nghỉ.'**
  String get exHowFootball;

  /// No description provided for @exNameBasketball.
  ///
  /// In vi, this message translates to:
  /// **'Bóng rổ'**
  String get exNameBasketball;

  /// No description provided for @exHowBasketball.
  ///
  /// In vi, this message translates to:
  /// **'Khởi động cổ chân và gối, tiếp đất mềm khi bật nhảy.'**
  String get exHowBasketball;

  /// No description provided for @exNameYoga.
  ///
  /// In vi, this message translates to:
  /// **'Yoga nhẹ'**
  String get exNameYoga;

  /// No description provided for @exHowYoga.
  ///
  /// In vi, this message translates to:
  /// **'Giữ mỗi tư thế trong khả năng, thở chậm, không ép người.'**
  String get exHowYoga;

  /// No description provided for @planTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch tập'**
  String get planTitle;

  /// No description provided for @planIntro.
  ///
  /// In vi, this message translates to:
  /// **'Trả lời vài câu để Nori gợi ý lịch hợp với bạn.'**
  String get planIntro;

  /// No description provided for @planCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lịch tập'**
  String get planCreate;

  /// No description provided for @planEdit.
  ///
  /// In vi, this message translates to:
  /// **'Đổi câu trả lời'**
  String get planEdit;

  /// No description provided for @planRest.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay là ngày nghỉ theo lịch. Vẫn muốn tập thì lấy buổi kế tiếp.'**
  String get planRest;

  /// No description provided for @planNext.
  ///
  /// In vi, this message translates to:
  /// **'Buổi kế tiếp: {value}'**
  String planNext(String value);

  /// No description provided for @planToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay: {value}'**
  String planToday(String value);

  /// No description provided for @planUseToday.
  ///
  /// In vi, this message translates to:
  /// **'Đưa vào kế hoạch hôm nay'**
  String get planUseToday;

  /// No description provided for @planBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Vì sức khỏe của bạn, Nori không tự lên lịch. Bạn hỏi bác sĩ xem tập thế nào là phù hợp rồi hãy bắt đầu.'**
  String get planBlocked;

  /// No description provided for @focusLower.
  ///
  /// In vi, this message translates to:
  /// **'Chân và mông'**
  String get focusLower;

  /// No description provided for @focusUpper.
  ///
  /// In vi, this message translates to:
  /// **'Thân trên'**
  String get focusUpper;

  /// No description provided for @focusCore.
  ///
  /// In vi, this message translates to:
  /// **'Bụng và lưng'**
  String get focusCore;

  /// No description provided for @focusFull.
  ///
  /// In vi, this message translates to:
  /// **'Toàn thân'**
  String get focusFull;

  /// No description provided for @todayPlanTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kế hoạch hôm nay'**
  String get todayPlanTitle;

  /// No description provided for @todayPlanEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bài nào. Chọn từ lịch gợi ý hoặc thư viện.'**
  String get todayPlanEmpty;

  /// No description provided for @todayPlanClear.
  ///
  /// In vi, this message translates to:
  /// **'Xóa cả kế hoạch'**
  String get todayPlanClear;

  /// No description provided for @todayPlanClearQuestion.
  ///
  /// In vi, this message translates to:
  /// **'Xóa toàn bộ kế hoạch hôm nay?'**
  String get todayPlanClearQuestion;

  /// No description provided for @todayPlanRemove.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ khỏi kế hoạch'**
  String get todayPlanRemove;

  /// No description provided for @startSession.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu tập'**
  String get startSession;

  /// No description provided for @setsReps.
  ///
  /// In vi, this message translates to:
  /// **'{value} hiệp × {reps} lần'**
  String setsReps(String value, String reps);

  /// No description provided for @setsSeconds.
  ///
  /// In vi, this message translates to:
  /// **'{value} hiệp × {reps} giây'**
  String setsSeconds(String value, String reps);

  /// No description provided for @minutesPlanned.
  ///
  /// In vi, this message translates to:
  /// **'{value} phút'**
  String minutesPlanned(String value);

  /// No description provided for @library.
  ///
  /// In vi, this message translates to:
  /// **'Thư viện bài tập'**
  String get library;

  /// No description provided for @libraryAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get libraryAll;

  /// No description provided for @libraryFavourites.
  ///
  /// In vi, this message translates to:
  /// **'Yêu thích'**
  String get libraryFavourites;

  /// No description provided for @libraryEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bài nào ở mục này.'**
  String get libraryEmpty;

  /// No description provided for @librarySample.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách mẫu có sẵn trong app.'**
  String get librarySample;

  /// No description provided for @kindCardio.
  ///
  /// In vi, this message translates to:
  /// **'Chạy, đạp xe, bơi'**
  String get kindCardio;

  /// No description provided for @kindBodyweight.
  ///
  /// In vi, this message translates to:
  /// **'Không cần tạ'**
  String get kindBodyweight;

  /// No description provided for @kindGym.
  ///
  /// In vi, this message translates to:
  /// **'Tạ và máy'**
  String get kindGym;

  /// No description provided for @kindSport.
  ///
  /// In vi, this message translates to:
  /// **'Thể thao, yoga'**
  String get kindSport;

  /// No description provided for @favouriteAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào yêu thích'**
  String get favouriteAdd;

  /// No description provided for @favouriteRemove.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ yêu thích'**
  String get favouriteRemove;

  /// No description provided for @addToToday.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào kế hoạch hôm nay'**
  String get addToToday;

  /// No description provided for @addedToToday.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm vào kế hoạch hôm nay'**
  String get addedToToday;

  /// No description provided for @exerciseGroups.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm cơ chính: {value}'**
  String exerciseGroups(String value);

  /// No description provided for @exerciseStrains.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lực lên: {value}'**
  String exerciseStrains(String value);

  /// No description provided for @exerciseStop.
  ///
  /// In vi, this message translates to:
  /// **'Nếu thấy đau, chóng mặt hoặc khó thở bất thường thì dừng lại.'**
  String get exerciseStop;

  /// No description provided for @prefsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bạn tập thế nào?'**
  String get prefsTitle;

  /// No description provided for @prefsExperience.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã tập tới đâu?'**
  String get prefsExperience;

  /// No description provided for @expNew.
  ///
  /// In vi, this message translates to:
  /// **'Mới bắt đầu'**
  String get expNew;

  /// No description provided for @expSometimes.
  ///
  /// In vi, this message translates to:
  /// **'Thỉnh thoảng'**
  String get expSometimes;

  /// No description provided for @expRegular.
  ///
  /// In vi, this message translates to:
  /// **'Đều đặn'**
  String get expRegular;

  /// No description provided for @prefsDays.
  ///
  /// In vi, this message translates to:
  /// **'Một tuần tập mấy ngày?'**
  String get prefsDays;

  /// No description provided for @daysValue.
  ///
  /// In vi, this message translates to:
  /// **'{value} ngày'**
  String daysValue(String value);

  /// No description provided for @prefsPlace.
  ///
  /// In vi, this message translates to:
  /// **'Bạn tập được ở đâu? (chọn được nhiều)'**
  String get prefsPlace;

  /// No description provided for @placeHome.
  ///
  /// In vi, this message translates to:
  /// **'Ở nhà'**
  String get placeHome;

  /// No description provided for @placeGym.
  ///
  /// In vi, this message translates to:
  /// **'Phòng gym'**
  String get placeGym;

  /// No description provided for @placeOutdoor.
  ///
  /// In vi, this message translates to:
  /// **'Ngoài trời'**
  String get placeOutdoor;

  /// No description provided for @prefsSore.
  ///
  /// In vi, this message translates to:
  /// **'Chỗ đang đau cần tránh (nếu có)'**
  String get prefsSore;

  /// No description provided for @soreKnee.
  ///
  /// In vi, this message translates to:
  /// **'Gối'**
  String get soreKnee;

  /// No description provided for @soreBack.
  ///
  /// In vi, this message translates to:
  /// **'Lưng'**
  String get soreBack;

  /// No description provided for @soreShoulder.
  ///
  /// In vi, this message translates to:
  /// **'Vai'**
  String get soreShoulder;

  /// No description provided for @soreWrist.
  ///
  /// In vi, this message translates to:
  /// **'Cổ tay'**
  String get soreWrist;

  /// No description provided for @prefsSafety.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có bệnh tim, huyết áp cao, đang mang thai, hoặc từng đau ngực, choáng khi vận động không?'**
  String get prefsSafety;

  /// No description provided for @yes.
  ///
  /// In vi, this message translates to:
  /// **'Có'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In vi, this message translates to:
  /// **'Không'**
  String get no;

  /// No description provided for @prefsPrivacy.
  ///
  /// In vi, this message translates to:
  /// **'Các câu trả lời này được lưu theo tài khoản của bạn, để đổi máy hay cài lại vẫn còn.'**
  String get prefsPrivacy;

  /// No description provided for @sessionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đang tập'**
  String get sessionTitle;

  /// No description provided for @sessionSet.
  ///
  /// In vi, this message translates to:
  /// **'Hiệp {value}'**
  String sessionSet(String value);

  /// No description provided for @sessionDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get sessionDone;

  /// No description provided for @sessionRest.
  ///
  /// In vi, this message translates to:
  /// **'Nghỉ {value} giây'**
  String sessionRest(String value);

  /// No description provided for @sessionSkipRest.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get sessionSkipRest;

  /// No description provided for @sessionFinish.
  ///
  /// In vi, this message translates to:
  /// **'Kết thúc buổi tập'**
  String get sessionFinish;

  /// No description provided for @sessionSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu buổi tập {minutes} phút.'**
  String sessionSaved(int minutes);

  /// No description provided for @sessionNothing.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đánh dấu ít nhất một hiệp đã tập nhé.'**
  String get sessionNothing;

  /// No description provided for @sessionLeave.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ buổi tập này? Những gì đã đánh dấu sẽ không được lưu.'**
  String get sessionLeave;

  /// No description provided for @sessionLeaveAction.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ buổi tập'**
  String get sessionLeaveAction;

  /// No description provided for @energyLoseMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Ăn ít hơn mức bạn đốt.'**
  String get energyLoseMeaning;

  /// No description provided for @energyMaintainMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Ăn ngang mức bạn đốt, không nhằm giảm hay tăng cân.'**
  String get energyMaintainMeaning;

  /// No description provided for @energyCurrent.
  ///
  /// In vi, this message translates to:
  /// **'Mốc ăn bạn đang đặt: {value} kcal mỗi ngày.'**
  String energyCurrent(String value);

  /// No description provided for @adviceEnough.
  ///
  /// In vi, this message translates to:
  /// **'Bạn ngủ đủ 7 giờ, mức người lớn được khuyên mỗi đêm.'**
  String get adviceEnough;

  /// No description provided for @adviceShortTonight.
  ///
  /// In vi, this message translates to:
  /// **'Ít hơn 7 giờ, mức người lớn được khuyên ngủ mỗi đêm. Nếu mai vẫn dậy lúc {wake}, tối nay thử đi ngủ trước {bed}.'**
  String adviceShortTonight(String wake, String bed);

  /// No description provided for @adviceShort.
  ///
  /// In vi, this message translates to:
  /// **'Ít hơn 7 giờ, mức người lớn được khuyên ngủ mỗi đêm.'**
  String get adviceShort;

  /// No description provided for @adviceLighter.
  ///
  /// In vi, this message translates to:
  /// **'Nếu hôm nay có tập, tab Tập sẽ gợi ý bản nhẹ hơn.'**
  String get adviceLighter;

  /// No description provided for @adviceTalk.
  ///
  /// In vi, this message translates to:
  /// **'Mấy ngày gần đây bạn ghi là không vui. Nói chuyện với người bạn tin cậy hoặc người có chuyên môn có thể giúp.'**
  String get adviceTalk;

  /// No description provided for @checksTitle.
  ///
  /// In vi, this message translates to:
  /// **'7 ngày qua'**
  String get checksTitle;

  /// No description provided for @checksLegend.
  ///
  /// In vi, this message translates to:
  /// **'Cột là giờ ngủ, vạch ngang là 7 giờ, khuôn mặt là tâm trạng.'**
  String get checksLegend;

  /// No description provided for @checksCompare.
  ///
  /// In vi, this message translates to:
  /// **'Sau đêm ngủ đủ 7 giờ, tâm trạng bạn ghi trung bình {enough}/5; sau đêm ngủ ít hơn là {short}/5.'**
  String checksCompare(String enough, String short);

  /// No description provided for @focusCardio.
  ///
  /// In vi, this message translates to:
  /// **'Chạy, đạp xe'**
  String get focusCardio;

  /// No description provided for @likeWalk.
  ///
  /// In vi, this message translates to:
  /// **'Đi bộ'**
  String get likeWalk;

  /// No description provided for @likeRun.
  ///
  /// In vi, this message translates to:
  /// **'Chạy bộ'**
  String get likeRun;

  /// No description provided for @likeCycle.
  ///
  /// In vi, this message translates to:
  /// **'Đạp xe'**
  String get likeCycle;

  /// No description provided for @likeSwim.
  ///
  /// In vi, this message translates to:
  /// **'Bơi'**
  String get likeSwim;

  /// No description provided for @likeCardio.
  ///
  /// In vi, this message translates to:
  /// **'Nhảy dây, leo cầu thang, máy cardio'**
  String get likeCardio;

  /// No description provided for @likeBodyweight.
  ///
  /// In vi, this message translates to:
  /// **'Hít đất, squat (không cần tạ)'**
  String get likeBodyweight;

  /// No description provided for @likeWeights.
  ///
  /// In vi, this message translates to:
  /// **'Tạ và máy tập'**
  String get likeWeights;

  /// No description provided for @likeSport.
  ///
  /// In vi, this message translates to:
  /// **'Thể thao, yoga'**
  String get likeSport;

  /// No description provided for @prefsLikes.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thích tập gì? (bỏ trống là tập đủ loại)'**
  String get prefsLikes;

  /// No description provided for @prefsPlaceMissing.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ít nhất một nơi.'**
  String get prefsPlaceMissing;

  /// No description provided for @libraryCount.
  ///
  /// In vi, this message translates to:
  /// **'Xem tất cả {count} bài tập'**
  String libraryCount(int count);

  /// No description provided for @planTired.
  ///
  /// In vi, this message translates to:
  /// **'Đêm qua bạn ngủ ít hoặc không ngon, nên đây là bản nhẹ hơn.'**
  String get planTired;

  /// No description provided for @planShowFull.
  ///
  /// In vi, this message translates to:
  /// **'Xem bản đầy đủ'**
  String get planShowFull;

  /// No description provided for @planShowLight.
  ///
  /// In vi, this message translates to:
  /// **'Xem bản nhẹ'**
  String get planShowLight;

  /// No description provided for @tiredToday.
  ///
  /// In vi, this message translates to:
  /// **'Đêm qua bạn ngủ ít hoặc không ngon, hôm nay nên tập nhẹ hơn.'**
  String get tiredToday;

  /// No description provided for @planLighten.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển sang bản nhẹ'**
  String get planLighten;

  /// No description provided for @continueWithGoogle.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục với Google'**
  String get continueWithGoogle;

  /// No description provided for @errorGoogle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đăng nhập được bằng Google. Bạn thử lại hoặc dùng email nhé.'**
  String get errorGoogle;

  /// No description provided for @errorAccountNotLinked.
  ///
  /// In vi, this message translates to:
  /// **'Email này đã đăng ký bằng mật khẩu. Bạn đăng nhập bằng email và mật khẩu nhé.'**
  String get errorAccountNotLinked;

  /// No description provided for @planLightNote.
  ///
  /// In vi, this message translates to:
  /// **'Bản nhẹ: ít hiệp và ít phút hơn.'**
  String get planLightNote;

  /// No description provided for @exNameIntervalRun.
  ///
  /// In vi, this message translates to:
  /// **'Chạy biến tốc'**
  String get exNameIntervalRun;

  /// No description provided for @exHowIntervalRun.
  ///
  /// In vi, this message translates to:
  /// **'Chạy nhanh 1 phút rồi chạy chậm 2 phút, lặp lại. Khởi động trước 5 phút.'**
  String get exHowIntervalRun;

  /// No description provided for @exNameBike.
  ///
  /// In vi, this message translates to:
  /// **'Đạp xe tại chỗ'**
  String get exNameBike;

  /// No description provided for @exHowBike.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh yên ngang hông, đạp đều, tăng lực cản từ từ. Cần có xe đạp tập.'**
  String get exHowBike;

  /// No description provided for @exNameWallPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Hít đất dựa tường'**
  String get exNameWallPushUp;

  /// No description provided for @exHowWallPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Đứng cách tường một sải tay, chống tay ngang vai, hạ ngực vào tường rồi đẩy ra. Dễ nhất trong các kiểu hít đất.'**
  String get exHowWallPushUp;

  /// No description provided for @exNameDiamondPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Hít đất kim cương'**
  String get exNameDiamondPushUp;

  /// No description provided for @exHowDiamondPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Hai bàn tay chụm thành hình thoi dưới ngực, khuỷu sát thân, hạ xuống rồi đẩy lên.'**
  String get exHowDiamondPushUp;

  /// No description provided for @exNameBurpee.
  ///
  /// In vi, this message translates to:
  /// **'Burpee'**
  String get exNameBurpee;

  /// No description provided for @exHowBurpee.
  ///
  /// In vi, this message translates to:
  /// **'Ngồi xổm chống tay, bật chân ra sau, hạ ngực, đẩy lên, thu chân về rồi bật nhảy.'**
  String get exHowBurpee;

  /// No description provided for @exNameClimber.
  ///
  /// In vi, this message translates to:
  /// **'Leo núi tại chỗ'**
  String get exNameClimber;

  /// No description provided for @exHowClimber.
  ///
  /// In vi, this message translates to:
  /// **'Ở tư thế chống đẩy, lần lượt kéo từng gối về phía ngực, giữ hông thấp.'**
  String get exHowClimber;

  /// No description provided for @exNameJumpingJack.
  ///
  /// In vi, this message translates to:
  /// **'Nhảy dang tay chân'**
  String get exNameJumpingJack;

  /// No description provided for @exHowJumpingJack.
  ///
  /// In vi, this message translates to:
  /// **'Nhảy dang chân đồng thời đưa tay lên đầu, rồi nhảy khép lại.'**
  String get exHowJumpingJack;

  /// No description provided for @exNamePullUp.
  ///
  /// In vi, this message translates to:
  /// **'Hít xà đơn'**
  String get exNamePullUp;

  /// No description provided for @exHowPullUp.
  ///
  /// In vi, this message translates to:
  /// **'Treo người trên xà, siết lưng và kéo cằm qua xà, hạ xuống có kiểm soát.'**
  String get exHowPullUp;

  /// No description provided for @exNameElliptical.
  ///
  /// In vi, this message translates to:
  /// **'Máy chạy elip'**
  String get exNameElliptical;

  /// No description provided for @exHowElliptical.
  ///
  /// In vi, this message translates to:
  /// **'Đứng thẳng, đạp đều theo vòng elip, phối hợp tay. Ít dằn gối.'**
  String get exHowElliptical;

  /// No description provided for @exNameRower.
  ///
  /// In vi, this message translates to:
  /// **'Máy chèo thuyền'**
  String get exNameRower;

  /// No description provided for @exHowRower.
  ///
  /// In vi, this message translates to:
  /// **'Đạp chân trước, ngả lưng nhẹ rồi kéo tay về; trả về theo thứ tự ngược lại.'**
  String get exHowRower;

  /// No description provided for @exNameRunWalk.
  ///
  /// In vi, this message translates to:
  /// **'Chạy xen kẽ đi bộ'**
  String get exNameRunWalk;

  /// No description provided for @exHowRunWalk.
  ///
  /// In vi, this message translates to:
  /// **'Chạy chậm 1 phút rồi đi bộ 2 phút, lặp lại. Hợp với người mới tập chạy.'**
  String get exHowRunWalk;

  /// No description provided for @dailyJobStudent.
  ///
  /// In vi, this message translates to:
  /// **'Học sinh, sinh viên'**
  String get dailyJobStudent;

  /// No description provided for @dailyJobOffice.
  ///
  /// In vi, this message translates to:
  /// **'Làm văn phòng'**
  String get dailyJobOffice;

  /// No description provided for @dailyJobDriver.
  ///
  /// In vi, this message translates to:
  /// **'Lái ô tô'**
  String get dailyJobDriver;

  /// No description provided for @dailyJobSales.
  ///
  /// In vi, this message translates to:
  /// **'Bán hàng, phục vụ'**
  String get dailyJobSales;

  /// No description provided for @dailyJobTeacher.
  ///
  /// In vi, this message translates to:
  /// **'Giáo viên'**
  String get dailyJobTeacher;

  /// No description provided for @dailyJobHome.
  ///
  /// In vi, this message translates to:
  /// **'Nội trợ, chăm con'**
  String get dailyJobHome;

  /// No description provided for @dailyJobBuilder.
  ///
  /// In vi, this message translates to:
  /// **'Phụ hồ, bốc vác'**
  String get dailyJobBuilder;

  /// No description provided for @dailyJobFarmer.
  ///
  /// In vi, this message translates to:
  /// **'Làm nông'**
  String get dailyJobFarmer;

  /// No description provided for @dailyJobOther.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get dailyJobOther;

  /// No description provided for @dailyJobLevel.
  ///
  /// In vi, this message translates to:
  /// **'Tính gần đúng theo mức: {level}.'**
  String dailyJobLevel(String level);

  /// No description provided for @dailyJobWhich.
  ///
  /// In vi, this message translates to:
  /// **'Một ngày của bạn giống mức nào nhất?'**
  String get dailyJobWhich;

  /// No description provided for @bmiValue.
  ///
  /// In vi, this message translates to:
  /// **'BMI của bạn: {value}'**
  String bmiValue(String value);

  /// No description provided for @bmiWithin.
  ///
  /// In vi, this message translates to:
  /// **'Cân nặng đang trong khoảng tham khảo so với chiều cao.'**
  String get bmiWithin;

  /// No description provided for @bmiAbove.
  ///
  /// In vi, this message translates to:
  /// **'Cân nặng đang cao hơn khoảng tham khảo so với chiều cao.'**
  String get bmiAbove;

  /// No description provided for @bmiRange.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng tham khảo cho chiều cao của bạn: {min}–{max} kg.'**
  String bmiRange(int min, int max);

  /// No description provided for @bmiNote.
  ///
  /// In vi, this message translates to:
  /// **'BMI chỉ để tham khảo, không tách được cơ với mỡ.'**
  String get bmiNote;

  /// No description provided for @energySuggested.
  ///
  /// In vi, this message translates to:
  /// **'{title} · Gợi ý'**
  String energySuggested(String title);

  /// No description provided for @goalConfirmMaleAge.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đủ 18 tuổi và không có rối loạn ăn uống.'**
  String get goalConfirmMaleAge;

  /// No description provided for @goalConfirmFemale.
  ///
  /// In vi, this message translates to:
  /// **'Tôi không mang thai và không có rối loạn ăn uống.'**
  String get goalConfirmFemale;

  /// No description provided for @goalConfirmMale.
  ///
  /// In vi, this message translates to:
  /// **'Tôi không có rối loạn ăn uống.'**
  String get goalConfirmMale;

  /// No description provided for @aiMealLabel.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã ăn uống gì?'**
  String get aiMealLabel;

  /// No description provided for @aiMealHint.
  ///
  /// In vi, this message translates to:
  /// **'Ghi cả số lượng, ví dụ: 4 viên há cảo, 1 ly cà phê sữa'**
  String get aiMealHint;

  /// No description provided for @aiMealButton.
  ///
  /// In vi, this message translates to:
  /// **'Để AI ước lượng calo'**
  String get aiMealButton;

  /// No description provided for @aiMealPrivacy.
  ///
  /// In vi, this message translates to:
  /// **'Câu bạn gõ được gửi cho Google (bản miễn phí): Google có thể dùng để cải thiện sản phẩm và người thật có thể đọc. Đừng ghi thông tin cá nhân.'**
  String get aiMealPrivacy;

  /// No description provided for @aiMealItem.
  ///
  /// In vi, this message translates to:
  /// **'{name}: khoảng {value} kcal'**
  String aiMealItem(String name, String value);

  /// No description provided for @aiMealCheck.
  ///
  /// In vi, this message translates to:
  /// **'AI ước lượng, có thể sai. Bạn xem và sửa rồi hãy lưu.'**
  String get aiMealCheck;

  /// No description provided for @aiMealNothing.
  ///
  /// In vi, this message translates to:
  /// **'Nori chưa nhận ra món nào. Bạn thử viết rõ hơn hoặc tự nhập bên dưới.'**
  String get aiMealNothing;

  /// No description provided for @aiMealFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ước lượng được. Bạn tự nhập bên dưới nhé.'**
  String get aiMealFailed;

  /// No description provided for @jobTextLabel.
  ///
  /// In vi, this message translates to:
  /// **'Bạn làm việc gì?'**
  String get jobTextLabel;

  /// No description provided for @jobTextHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: chạy xe máy giao hàng cả ngày'**
  String get jobTextHint;

  /// No description provided for @jobTextAsk.
  ///
  /// In vi, this message translates to:
  /// **'Để AI xếp mức'**
  String get jobTextAsk;

  /// No description provided for @jobTextFirst.
  ///
  /// In vi, this message translates to:
  /// **'Bạn bấm “Để AI xếp mức” trước nhé.'**
  String get jobTextFirst;

  /// No description provided for @jobTextYear.
  ///
  /// In vi, this message translates to:
  /// **'Bạn nhập năm sinh ở trên trước nhé.'**
  String get jobTextYear;

  /// No description provided for @jobTextFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xếp được. Bạn chọn mức giống nhất nhé.'**
  String get jobTextFailed;

  /// No description provided for @jobTextChange.
  ///
  /// In vi, this message translates to:
  /// **'Tự chọn mức khác'**
  String get jobTextChange;

  /// No description provided for @motionLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hình minh họa động tác {name}'**
  String motionLabel(String name);

  /// No description provided for @motionNote.
  ///
  /// In vi, this message translates to:
  /// **'Hình minh họa đơn giản. Đau thì dừng.'**
  String get motionNote;

  /// No description provided for @exAvoidPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: võng lưng, đẩy mông cao, khuỷu tay xòe ngang vai.'**
  String get exAvoidPushUp;

  /// No description provided for @exAvoidKneePushUp.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: gập ở hông, đẩy mông cao, đầu cúi xuống.'**
  String get exAvoidKneePushUp;

  /// No description provided for @exAvoidSquat.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: nhón gót, gối đổ vào trong, gù lưng.'**
  String get exAvoidSquat;

  /// No description provided for @exAvoidBridge.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: ưỡn lưng quá mức, đẩy bằng mũi chân.'**
  String get exAvoidBridge;

  /// No description provided for @exAvoidLunge.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: gối trước đổ vào trong, nghiêng người ra trước nhiều.'**
  String get exAvoidLunge;

  /// No description provided for @exAvoidCrunch.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: kéo cổ bằng tay, bật người lên bằng đà.'**
  String get exAvoidCrunch;

  /// No description provided for @exAvoidWallPushUp.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: võng lưng, nhún vai lên tai.'**
  String get exAvoidWallPushUp;

  /// No description provided for @exAvoidJumpingJack.
  ///
  /// In vi, this message translates to:
  /// **'Tránh: tiếp đất mạnh bằng gót, khóa thẳng gối.'**
  String get exAvoidJumpingJack;

  /// No description provided for @exerciseKcal.
  ///
  /// In vi, this message translates to:
  /// **'Ước tính khoảng {kcal} kcal cho {minutes} phút, với cân nặng {weight} kg.'**
  String exerciseKcal(int kcal, int minutes, String weight);

  /// No description provided for @exerciseKcalNoWeight.
  ///
  /// In vi, this message translates to:
  /// **'Nhập cân nặng ở tab Hồ sơ để xem ước tính calo.'**
  String get exerciseKcalNoWeight;

  /// No description provided for @exercisePlannedKcal.
  ///
  /// In vi, this message translates to:
  /// **'Ước tính đốt khoảng {kcal} kcal'**
  String exercisePlannedKcal(int kcal);

  /// No description provided for @remindersTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc nhở'**
  String get remindersTitle;

  /// No description provided for @remindersEntry.
  ///
  /// In vi, this message translates to:
  /// **'Tập luyện, bữa ăn, giờ ngủ…'**
  String get remindersEntry;

  /// No description provided for @remindersAll.
  ///
  /// In vi, this message translates to:
  /// **'Bật tất cả'**
  String get remindersAll;

  /// No description provided for @remindersPhoneOnly.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc nhở chỉ chạy trên điện thoại (Android, iPhone), bản này không bật được.'**
  String get remindersPhoneOnly;

  /// No description provided for @remindersDenied.
  ///
  /// In vi, this message translates to:
  /// **'Nori chưa được phép gửi thông báo. Mở Cài đặt của điện thoại để cho phép.'**
  String get remindersDenied;

  /// No description provided for @remindersFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đặt được lịch nhắc. Thử lại sau.'**
  String get remindersFailed;

  /// No description provided for @remindersNote.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào một dòng để đổi giờ. Điện thoại tự nhắc, kể cả khi không có mạng; giờ có thể lệch vài phút.'**
  String get remindersNote;

  /// No description provided for @reminderWorkout.
  ///
  /// In vi, this message translates to:
  /// **'Tập luyện'**
  String get reminderWorkout;

  /// No description provided for @reminderBreakfast.
  ///
  /// In vi, this message translates to:
  /// **'Bữa sáng'**
  String get reminderBreakfast;

  /// No description provided for @reminderLunch.
  ///
  /// In vi, this message translates to:
  /// **'Bữa trưa'**
  String get reminderLunch;

  /// No description provided for @reminderDinner.
  ///
  /// In vi, this message translates to:
  /// **'Bữa tối'**
  String get reminderDinner;

  /// No description provided for @reminderWater.
  ///
  /// In vi, this message translates to:
  /// **'Uống nước'**
  String get reminderWater;

  /// No description provided for @reminderCheckIn.
  ///
  /// In vi, this message translates to:
  /// **'Giấc ngủ và tâm trạng'**
  String get reminderCheckIn;

  /// No description provided for @reminderBedtime.
  ///
  /// In vi, this message translates to:
  /// **'Giờ đi ngủ'**
  String get reminderBedtime;

  /// No description provided for @reminderWeigh.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật cân nặng'**
  String get reminderWeigh;

  /// No description provided for @reminderWorkoutBody.
  ///
  /// In vi, this message translates to:
  /// **'Đến giờ tập rồi. Mở Nori xem buổi hôm nay.'**
  String get reminderWorkoutBody;

  /// No description provided for @reminderMealBody.
  ///
  /// In vi, this message translates to:
  /// **'Ghi lại bữa này vào Nori nhé.'**
  String get reminderMealBody;

  /// No description provided for @reminderWaterBody.
  ///
  /// In vi, this message translates to:
  /// **'Nghỉ tay một chút và uống nước nhé.'**
  String get reminderWaterBody;

  /// No description provided for @reminderCheckInBody.
  ///
  /// In vi, this message translates to:
  /// **'Đêm qua bạn ngủ thế nào, hôm nay bạn thấy sao?'**
  String get reminderCheckInBody;

  /// No description provided for @reminderBedtimeBody.
  ///
  /// In vi, this message translates to:
  /// **'Sắp đến giờ ngủ bạn đã chọn.'**
  String get reminderBedtimeBody;

  /// No description provided for @reminderWeighBody.
  ///
  /// In vi, this message translates to:
  /// **'Nếu đã cân lại, cập nhật để Nori tính cho sát.'**
  String get reminderWeighBody;

  /// No description provided for @reminderEveryDay.
  ///
  /// In vi, this message translates to:
  /// **'Hằng ngày'**
  String get reminderEveryDay;

  /// No description provided for @reminderSunday.
  ///
  /// In vi, this message translates to:
  /// **'Chủ nhật'**
  String get reminderSunday;

  /// No description provided for @reminderNoWorkout.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có lịch tập để nhắc'**
  String get reminderNoWorkout;

  /// No description provided for @photoTake.
  ///
  /// In vi, this message translates to:
  /// **'Chụp món ăn'**
  String get photoTake;

  /// No description provided for @photoChoose.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ảnh'**
  String get photoChoose;

  /// No description provided for @photoRemove.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ ảnh'**
  String get photoRemove;

  /// No description provided for @photoOfMeal.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh bữa ăn'**
  String get photoOfMeal;

  /// No description provided for @photoUnreadable.
  ///
  /// In vi, this message translates to:
  /// **'Không hiển thị được ảnh này.'**
  String get photoUnreadable;

  /// No description provided for @photoPrivacy.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh được thu nhỏ rồi gửi cho Google (bản miễn phí) để ước lượng: Google có thể dùng và người thật có thể xem. Chỉ chụp đồ ăn, đừng để lộ người hay giấy tờ.'**
  String get photoPrivacy;

  /// No description provided for @photoLooking.
  ///
  /// In vi, this message translates to:
  /// **'Đang xem ảnh…'**
  String get photoLooking;

  /// No description provided for @photoNothing.
  ///
  /// In vi, this message translates to:
  /// **'AI chưa nhận ra món nào trong ảnh. Bạn tự nhập nhé.'**
  String get photoNothing;

  /// No description provided for @photoPickerFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được máy ảnh hoặc ảnh. Kiểm tra quyền của Nori trong Cài đặt.'**
  String get photoPickerFailed;

  /// No description provided for @photoTooBig.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh này quá lớn. Chọn ảnh khác nhé.'**
  String get photoTooBig;

  /// No description provided for @photoNotSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu bữa ăn nhưng chưa lưu được ảnh. Mở bữa ăn để thêm lại.'**
  String get photoNotSaved;

  /// No description provided for @sleepRepeat.
  ///
  /// In vi, this message translates to:
  /// **'Giống lần trước ({bed} – {wake})? Chạm một mức để ghi.'**
  String sleepRepeat(String bed, String wake);

  /// No description provided for @avatarTake.
  ///
  /// In vi, this message translates to:
  /// **'Chụp ảnh'**
  String get avatarTake;

  /// No description provided for @avatarChange.
  ///
  /// In vi, this message translates to:
  /// **'Đổi ảnh đại diện'**
  String get avatarChange;

  /// No description provided for @reminderComeBack.
  ///
  /// In vi, this message translates to:
  /// **'Lâu chưa mở Nori'**
  String get reminderComeBack;

  /// No description provided for @reminderComeBackBody.
  ///
  /// In vi, this message translates to:
  /// **'Mấy hôm rồi chưa gặp bạn. Ghé Nori một chút nhé.'**
  String get reminderComeBackBody;

  /// No description provided for @reminderComeBackWhen.
  ///
  /// In vi, this message translates to:
  /// **'Sau 2, 5 và 10 ngày không mở'**
  String get reminderComeBackWhen;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
