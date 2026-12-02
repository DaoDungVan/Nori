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
  /// **'Giữ cân'**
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
