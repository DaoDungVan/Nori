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
  String get muscleStat => 'nhóm cơ';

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
  String get todayEmptyTitle => 'Chưa có ghi nhận nào';

  @override
  String get todayEmptyBody => 'Bấm nút + để thêm bữa ăn hoặc buổi tập.';

  @override
  String get kcalLeft => 'kcal còn lại';

  @override
  String get kcalOver => 'kcal vượt mục tiêu';

  @override
  String get kcalEaten => 'kcal đã nạp';

  @override
  String get estimateNote => 'Số calo là ước tính.';

  @override
  String get kcalNotEntered => 'Chưa nhập calo';

  @override
  String budgetGoal(String target) {
    return 'Mục tiêu $target';
  }

  @override
  String budgetWithWorkout(String target, String burned) {
    return 'Mục tiêu $target + tập $burned';
  }

  @override
  String sumLeft(String budget, String eaten, String left) {
    return '$budget − đã ăn $eaten = còn $left kcal (ước tính)';
  }

  @override
  String sumOver(String budget, String eaten, String over) {
    return '$budget − đã ăn $eaten = vượt $over kcal (ước tính)';
  }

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
  String get signInSubtitle => 'Đăng nhập để tiếp tục cùng Nori.';

  @override
  String get signUpTitle => 'Mình là Nori';

  @override
  String get signUpSubtitle => 'Tạo tài khoản để lưu nhật ký của riêng bạn.';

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
}
