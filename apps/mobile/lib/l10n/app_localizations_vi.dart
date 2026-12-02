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
  String get hello => 'Chào bạn!';

  @override
  String get tabToday => 'Hôm nay';

  @override
  String get tabWorkout => 'Tập';

  @override
  String get profileTitle => 'Hồ sơ';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String get previousDay => 'Ngày trước';

  @override
  String get nextDay => 'Ngày sau';

  @override
  String get add => 'Thêm';

  @override
  String get noGoalCaption => 'chưa đặt mục tiêu';

  @override
  String insightToday(String groups) {
    return 'Hôm nay bạn tập $groups';
  }

  @override
  String insightPast(String groups) {
    return 'Ngày này bạn tập $groups';
  }

  @override
  String listAnd(String first, String last) {
    return '$first và $last';
  }

  @override
  String get seeBody => 'Xem hình cơ';

  @override
  String get timelineTitle => 'Trong ngày';

  @override
  String get edit => 'Sửa';

  @override
  String get editMealTitle => 'Sửa bữa ăn';

  @override
  String get editWorkoutTitle => 'Sửa buổi tập';

  @override
  String mealOfType(String type) {
    return 'Bữa $type';
  }

  @override
  String get detailCalories => 'Calo (ước tính)';

  @override
  String get detailBurned => 'Calo tiêu hao (ước tính)';

  @override
  String get detailDuration => 'Thời lượng';

  @override
  String get detailMuscles => 'Nhóm cơ';

  @override
  String get detailTime => 'Giờ';

  @override
  String get themeTitle => 'Giao diện';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get kcalLeft => 'kcal còn ăn được';

  @override
  String get kcalOver => 'kcal vượt mục tiêu';

  @override
  String get estimateNote => 'Số calo là ước tính.';

  @override
  String get kcalNotEntered => 'Chưa nhập calo';

  @override
  String get setGoal => 'Đặt mục tiêu calo';

  @override
  String get addMeal => 'Bữa ăn';

  @override
  String get addWorkout => 'Buổi tập';

  @override
  String get workoutsTitle => 'Buổi tập trong ngày';

  @override
  String kcalValue(String value) {
    return '$value kcal';
  }

  @override
  String minutesValue(int value) {
    return '$value phút';
  }

  @override
  String get newMealTitle => 'Thêm bữa ăn';

  @override
  String get mealNameLabel => 'Món ăn';

  @override
  String get mealCaloriesLabel => 'Calo (kcal, ước tính)';

  @override
  String get mealBreakfast => 'Sáng';

  @override
  String get mealLunch => 'Trưa';

  @override
  String get mealDinner => 'Tối';

  @override
  String get mealSnack => 'Phụ';

  @override
  String get newWorkoutTitle => 'Thêm buổi tập';

  @override
  String get activityLabel => 'Bài tập';

  @override
  String get durationLabel => 'Thời lượng (phút)';

  @override
  String get burnedLabel => 'Calo tiêu hao (ước tính, không bắt buộc)';

  @override
  String get muscleGroupsLabel => 'Nhóm cơ đã tập';

  @override
  String get muscleChest => 'Ngực';

  @override
  String get muscleBack => 'Lưng';

  @override
  String get muscleShoulders => 'Vai';

  @override
  String get muscleArms => 'Tay';

  @override
  String get muscleCore => 'Bụng';

  @override
  String get muscleGlutes => 'Mông';

  @override
  String get muscleLegs => 'Chân';

  @override
  String get goalTitle => 'Mục tiêu calo mỗi ngày';

  @override
  String get goalFieldLabel => 'Calo nạp (kcal)';

  @override
  String get goalConfirm =>
      'Tôi đủ 18 tuổi, không mang thai và không có rối loạn ăn uống.';

  @override
  String get goalAdvice =>
      'Nếu chưa chắc, hãy hỏi người có chuyên môn trước khi đặt mục tiêu.';

  @override
  String get goalConfirmRequired => 'Cần xác nhận trước khi đặt mục tiêu.';

  @override
  String get goalRemove => 'Bỏ mục tiêu';

  @override
  String get goalNone => 'Chưa đặt';

  @override
  String get save => 'Lưu';

  @override
  String get cancel => 'Hủy';

  @override
  String get delete => 'Xóa';

  @override
  String deleteQuestion(String name) {
    return 'Xóa “$name”?';
  }

  @override
  String get fieldRequired => 'Không được để trống.';

  @override
  String numberRange(int min, int max) {
    return 'Nhập số từ $min đến $max.';
  }

  @override
  String trainedToday(String groups) {
    return 'Đã tập: $groups';
  }

  @override
  String get trainedNone => 'Chưa ghi nhóm cơ nào trong ngày này.';

  @override
  String get bodyFront => 'Trước';

  @override
  String get bodyBack => 'Sau';

  @override
  String get bodyNote => 'Hình minh họa theo nhóm cơ bạn chọn.';

  @override
  String get workoutEmpty => 'Chưa có buổi tập nào trong ngày này.';

  @override
  String get signInTitle => 'Chào mừng bạn trở lại';

  @override
  String get signInSubtitle => 'Hôm nay bạn ăn gì, tập gì rồi?';

  @override
  String get signUpTitle => 'Mình là Nori';

  @override
  String get signUpSubtitle => 'Theo dõi bữa ăn, buổi tập và calo mỗi ngày.';

  @override
  String get nameLabel => 'Tên gọi';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get showPassword => 'Hiện mật khẩu';

  @override
  String get hidePassword => 'Ẩn mật khẩu';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signUp => 'Tạo tài khoản';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get signOutQuestion => 'Đăng xuất khỏi thiết bị này?';

  @override
  String get goToSignUp => 'Chưa có tài khoản? Tạo mới';

  @override
  String get goToSignIn => 'Đã có tài khoản? Đăng nhập';

  @override
  String get nameRequired => 'Nhập tên gọi của bạn.';

  @override
  String get emailInvalid => 'Email chưa đúng dạng.';

  @override
  String passwordTooShort(int length) {
    return 'Mật khẩu cần ít nhất $length ký tự.';
  }

  @override
  String get errorWrongCredentials => 'Email hoặc mật khẩu không đúng.';

  @override
  String get errorEmailTaken => 'Email này đã có tài khoản. Hãy đăng nhập.';

  @override
  String get errorInvalidInput =>
      'Thông tin chưa hợp lệ. Kiểm tra lại giúp Nori.';

  @override
  String get errorTooManyAttempts =>
      'Bạn thử quá nhiều lần. Đợi một chút rồi thử lại.';

  @override
  String get errorNetwork =>
      'Không kết nối được máy chủ. Kiểm tra mạng rồi thử lại.';

  @override
  String get errorServer => 'Máy chủ đang gặp lỗi. Thử lại sau.';

  @override
  String get retry => 'Thử lại';

  @override
  String greetingName(String name) {
    return 'Chào $name';
  }

  @override
  String get mealsTitle => 'Bữa ăn';

  @override
  String get trainingTitle => 'Tập luyện';

  @override
  String get statTarget => 'Không ăn quá';

  @override
  String get statEaten => 'Đã ăn';

  @override
  String get statBurned => 'Tập đốt thêm';

  @override
  String get notLogged => 'Chưa ghi';

  @override
  String get weekTitle => '7 ngày qua';

  @override
  String get weekUnit => 'Đã ăn (kcal)';

  @override
  String weekAverage(int count, String value) {
    return 'Trung bình $count ngày trước đã ghi: $value kcal';
  }

  @override
  String get weekEmpty => 'Chưa ghi ngày nào trước đó.';

  @override
  String weekTarget(String value) {
    return 'Vạch ngang: không ăn quá $value kcal';
  }

  @override
  String get weekNoData => 'chưa ghi';

  @override
  String get frequentTitle => 'Món bạn hay ăn';

  @override
  String frequentCount(int count) {
    return 'đã ghi $count lần';
  }

  @override
  String addedMeal(String name) {
    return 'Đã thêm $name';
  }

  @override
  String sumGoal(String target) {
    return '$target được ăn tối đa';
  }

  @override
  String sumGoalWithWorkout(String target, String burned) {
    return '$target được ăn tối đa + $burned tập';
  }

  @override
  String sumLine(String budget, String eaten, String result) {
    return '$budget − $eaten đã ăn = $result';
  }

  @override
  String sumOverResult(String over) {
    return 'vượt $over';
  }

  @override
  String get overSlightTitle => 'Hơn mục tiêu một chút';

  @override
  String get overClearTitle => 'Hơn mục tiêu khá nhiều';

  @override
  String get overHighTitle => 'Hơn mục tiêu rất nhiều';

  @override
  String overAmount(String over) {
    return 'Đã ăn hơn mục tiêu $over kcal (ước tính).';
  }

  @override
  String get overClearAdvice => 'Bạn xem lại các món đã ghi trong ngày nhé.';

  @override
  String get overHighAdvice =>
      'Các bữa sau bạn cứ ăn như bình thường nhé. Nếu chuyện này hay lặp lại hoặc bạn thấy khó kiểm soát việc ăn, bạn có thể trao đổi với người có chuyên môn.';

  @override
  String get understood => 'Đã hiểu';

  @override
  String get wellbeingTitle => 'Tâm trạng và giấc ngủ';

  @override
  String get moodQuestionToday => 'Hôm nay bạn thấy thế nào?';

  @override
  String get moodQuestionPast => 'Hôm đó bạn thấy thế nào?';

  @override
  String get mood1 => 'Rất tệ';

  @override
  String get mood2 => 'Không vui';

  @override
  String get mood3 => 'Bình thường';

  @override
  String get mood4 => 'Vui';

  @override
  String get mood5 => 'Rất vui';

  @override
  String get moodRemove => 'Xóa tâm trạng';

  @override
  String moodRecord(String mood) {
    return 'Tâm trạng: $mood';
  }

  @override
  String get sleepTitle => 'Giấc ngủ';

  @override
  String get sleepEmpty => 'Chưa ghi giấc ngủ';

  @override
  String get sleepAdd => 'Ghi giấc ngủ';

  @override
  String get sleepEdit => 'Sửa';

  @override
  String get sleepBedLabel => 'Giờ đi ngủ';

  @override
  String get sleepWakeLabel => 'Giờ thức dậy';

  @override
  String get sleepQualityLabel => 'Ngủ thế nào?';

  @override
  String get sleepSameTime => 'Giờ đi ngủ và giờ thức dậy phải khác nhau.';

  @override
  String sleepHours(String hours) {
    return '$hours giờ';
  }

  @override
  String sleepHoursMinutes(String hours, String minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String get quality1 => 'Rất kém';

  @override
  String get quality2 => 'Kém';

  @override
  String get quality3 => 'Tạm được';

  @override
  String get quality4 => 'Ngon';

  @override
  String get quality5 => 'Rất ngon';

  @override
  String get bodyTitle => 'Cho Nori biết về bạn';

  @override
  String get bodyIntro =>
      'Để ước tính mỗi ngày bạn đốt bao nhiêu calo. Bạn sửa hoặc xóa được ở tab Hồ sơ.';

  @override
  String get bodyHeight => 'Chiều cao (cm)';

  @override
  String get bodyWeight => 'Cân nặng (kg)';

  @override
  String get bodyBirthYear => 'Năm sinh';

  @override
  String get bodySex => 'Giới tính (công thức tính cần)';

  @override
  String get bodyFemale => 'Nữ';

  @override
  String get bodyMale => 'Nam';

  @override
  String get bodyActivity => 'Một ngày bình thường, chưa tính buổi tập';

  @override
  String get activityMostlySitting => 'Ngồi là chính';

  @override
  String get activityOnFeet => 'Đứng, đi lại nhiều';

  @override
  String get activityPhysicalWork => 'Làm việc tay chân';

  @override
  String get bodyChooseOne => 'Bạn chọn một mục nhé.';

  @override
  String get bodyCalculate => 'Tính cho tôi';

  @override
  String get bodyTileTitle => 'Chiều cao, cân nặng';

  @override
  String get bodyTileHint => 'Ước tính calo bạn đốt mỗi ngày';

  @override
  String get bodyDelete => 'Xóa số đo';

  @override
  String get energyTitle => 'Mỗi ngày bạn đốt khoảng';

  @override
  String energyResting(String value) {
    return 'Riêng lúc nghỉ khoảng $value kcal. Buổi tập được cộng thêm khi bạn ghi.';
  }

  @override
  String get energyChoose => 'Bạn muốn gì?';

  @override
  String get energyLose => 'Giảm cân';

  @override
  String get energyMaintain => 'Giữ cân';

  @override
  String energyUpTo(String value) {
    return 'Ăn tối đa $value kcal mỗi ngày';
  }

  @override
  String get energyUse => 'Dùng mốc này';

  @override
  String get energyLater => 'Để sau';

  @override
  String get energyEnter => 'Vào app';

  @override
  String get energyBack => 'Sửa số đo';

  @override
  String get energyUnderAge =>
      'Công thức này dành cho người từ 18 tuổi, nên Nori không đặt mức calo cho bạn. Bạn vẫn ghi ăn, tập và ngủ như bình thường.';

  @override
  String get energyUnderweight =>
      'Cân nặng đang thấp so với chiều cao, nên Nori không đề xuất giảm cân. Bạn có thể trao đổi với người có chuyên môn.';

  @override
  String get energyNote => 'Đây là ước tính, không phải tư vấn y khoa.';
}
