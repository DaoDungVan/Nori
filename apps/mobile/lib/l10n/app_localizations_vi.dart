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
  String get energyMaintain => 'Giữ nguyên cân nặng';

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

  @override
  String get exNameWalk => 'Đi bộ nhanh';

  @override
  String get exHowWalk =>
      'Đi nhanh hơn bình thường, vẫn nói chuyện được. Vai thả lỏng, tay đánh tự nhiên.';

  @override
  String get exNameRun => 'Chạy bộ';

  @override
  String get exHowRun =>
      'Chạy chậm, đáp chân nhẹ ngay dưới người. Hụt hơi thì chuyển sang đi bộ rồi chạy tiếp.';

  @override
  String get exNameCycle => 'Đạp xe ngoài trời';

  @override
  String get exHowCycle =>
      'Chỉnh yên để gối còn hơi cong khi bàn đạp ở thấp nhất. Đạp đều, không gồng vai.';

  @override
  String get exNameSwim => 'Bơi';

  @override
  String get exHowSwim =>
      'Bơi đều với kiểu bạn quen, nghỉ ở thành bể khi cần. Chỉ bơi ở nơi an toàn.';

  @override
  String get exNameMarch => 'Đi bộ tại chỗ';

  @override
  String get exHowMarch =>
      'Nâng gối vừa phải, đánh tay theo nhịp. Giữ lưng thẳng.';

  @override
  String get exNameJumpRope => 'Nhảy dây';

  @override
  String get exHowJumpRope =>
      'Nhảy thấp, quay dây bằng cổ tay, tiếp đất bằng nửa trước bàn chân.';

  @override
  String get exNameStairs => 'Leo cầu thang';

  @override
  String get exHowStairs =>
      'Bước cả bàn chân lên bậc, vịn tay nếu cần, đi xuống chậm.';

  @override
  String get exNamePushUp => 'Hít đất';

  @override
  String get exHowPushUp =>
      'Tay rộng hơn vai một chút, thân thẳng từ đầu đến gót. Hạ ngực gần sàn rồi đẩy lên.';

  @override
  String get exNameKneePushUp => 'Hít đất quỳ gối';

  @override
  String get exHowKneePushUp =>
      'Như hít đất nhưng đầu gối chạm sàn, hông không đẩy cao.';

  @override
  String get exNameSquat => 'Squat';

  @override
  String get exHowSquat =>
      'Chân rộng bằng vai, đẩy hông ra sau như ngồi xuống ghế, gối đi theo hướng mũi chân.';

  @override
  String get exNameGluteBridge => 'Cầu mông';

  @override
  String get exHowGluteBridge =>
      'Nằm ngửa, co gối, đẩy hông lên đến khi vai, hông, gối thẳng hàng rồi hạ chậm.';

  @override
  String get exNamePlank => 'Plank';

  @override
  String get exHowPlank =>
      'Chống khuỷu tay dưới vai, siết bụng và mông, không võng lưng. Thở đều.';

  @override
  String get exNameLunge => 'Lunge (chùng chân)';

  @override
  String get exHowLunge =>
      'Bước một chân lên, hạ gối sau gần sàn, thân thẳng. Đổi chân.';

  @override
  String get exNameCrunch => 'Gập bụng';

  @override
  String get exHowCrunch =>
      'Nằm co gối, nâng vai khỏi sàn bằng cơ bụng, không kéo cổ bằng tay.';

  @override
  String get exNameBirdDog => 'Chim chó (bird dog)';

  @override
  String get exHowBirdDog =>
      'Quỳ chống tay, duỗi tay này cùng chân kia, giữ hông không xoay. Đổi bên.';

  @override
  String get exNameSuperman => 'Superman';

  @override
  String get exHowSuperman =>
      'Nằm sấp, nâng nhẹ ngực và chân khỏi sàn, giữ một nhịp rồi hạ.';

  @override
  String get exNameChairDip => 'Chống đẩy sau với ghế';

  @override
  String get exHowChairDip =>
      'Chống tay lên mép ghế chắc chắn, hạ người bằng khuỷu tay rồi đẩy lên.';

  @override
  String get exNameBenchPress => 'Đẩy ngực';

  @override
  String get exHowBenchPress =>
      'Nằm trên ghế, hạ tạ về giữa ngực có kiểm soát rồi đẩy lên. Mới tập thì nhờ người đỡ.';

  @override
  String get exNameLatPulldown => 'Kéo xô';

  @override
  String get exHowLatPulldown =>
      'Kéo thanh xuống trước ngực, kéo bằng lưng, không ngả người quá nhiều.';

  @override
  String get exNameSeatedRow => 'Chèo cáp ngồi';

  @override
  String get exHowSeatedRow =>
      'Ngồi thẳng lưng, kéo tay cầm về bụng, ép hai bả vai lại.';

  @override
  String get exNameLegPress => 'Đạp đùi';

  @override
  String get exHowLegPress =>
      'Lưng và hông áp ghế, đẩy bằng cả bàn chân, không khóa gối ở cuối.';

  @override
  String get exNameDeadlift => 'Deadlift';

  @override
  String get exHowDeadlift =>
      'Lưng thẳng, tạ sát chân, đứng lên bằng hông và đùi. Học kỹ thuật với tạ nhẹ trước.';

  @override
  String get exNameShoulderPress => 'Đẩy vai';

  @override
  String get exHowShoulderPress =>
      'Đẩy tạ từ ngang vai lên trên đầu, siết bụng, không ưỡn lưng.';

  @override
  String get exNameBicepsCurl => 'Cuốn tạ tay trước';

  @override
  String get exHowBicepsCurl =>
      'Khuỷu tay giữ sát người, nâng tạ lên rồi hạ chậm.';

  @override
  String get exNameBadminton => 'Cầu lông';

  @override
  String get exHowBadminton => 'Khởi động cổ chân, gối, vai trước khi chơi.';

  @override
  String get exNameFootball => 'Đá bóng';

  @override
  String get exHowFootball => 'Khởi động kỹ, uống nước trong lúc nghỉ.';

  @override
  String get exNameBasketball => 'Bóng rổ';

  @override
  String get exHowBasketball =>
      'Khởi động cổ chân và gối, tiếp đất mềm khi bật nhảy.';

  @override
  String get exNameYoga => 'Yoga nhẹ';

  @override
  String get exHowYoga =>
      'Giữ mỗi tư thế trong khả năng, thở chậm, không ép người.';

  @override
  String get planTitle => 'Lịch tập';

  @override
  String get planIntro => 'Trả lời vài câu để Nori gợi ý lịch hợp với bạn.';

  @override
  String get planCreate => 'Tạo lịch tập';

  @override
  String get planEdit => 'Đổi câu trả lời';

  @override
  String get planRest =>
      'Hôm nay là ngày nghỉ theo lịch. Vẫn muốn tập thì lấy buổi kế tiếp.';

  @override
  String planNext(String value) {
    return 'Buổi kế tiếp: $value';
  }

  @override
  String planToday(String value) {
    return 'Hôm nay: $value';
  }

  @override
  String get planUseToday => 'Đưa vào kế hoạch hôm nay';

  @override
  String get planBlocked =>
      'Vì sức khỏe của bạn, Nori không tự lên lịch. Bạn hỏi bác sĩ xem tập thế nào là phù hợp rồi hãy bắt đầu.';

  @override
  String get focusLower => 'Chân và mông';

  @override
  String get focusUpper => 'Thân trên';

  @override
  String get focusCore => 'Bụng và lưng';

  @override
  String get focusFull => 'Toàn thân';

  @override
  String get todayPlanTitle => 'Kế hoạch hôm nay';

  @override
  String get todayPlanEmpty =>
      'Chưa có bài nào. Chọn từ lịch gợi ý hoặc thư viện.';

  @override
  String get todayPlanClear => 'Xóa cả kế hoạch';

  @override
  String get todayPlanClearQuestion => 'Xóa toàn bộ kế hoạch hôm nay?';

  @override
  String get todayPlanRemove => 'Bỏ khỏi kế hoạch';

  @override
  String get startSession => 'Bắt đầu tập';

  @override
  String setsReps(String value, String reps) {
    return '$value hiệp × $reps lần';
  }

  @override
  String setsSeconds(String value, String reps) {
    return '$value hiệp × $reps giây';
  }

  @override
  String minutesPlanned(String value) {
    return '$value phút';
  }

  @override
  String get library => 'Thư viện bài tập';

  @override
  String get libraryAll => 'Tất cả';

  @override
  String get libraryFavourites => 'Yêu thích';

  @override
  String get libraryEmpty => 'Chưa có bài nào ở mục này.';

  @override
  String get librarySample => 'Danh sách mẫu có sẵn trong app.';

  @override
  String get kindCardio => 'Chạy, đạp xe, bơi';

  @override
  String get kindBodyweight => 'Không cần tạ';

  @override
  String get kindGym => 'Tạ và máy';

  @override
  String get kindSport => 'Thể thao, yoga';

  @override
  String get favouriteAdd => 'Thêm vào yêu thích';

  @override
  String get favouriteRemove => 'Bỏ yêu thích';

  @override
  String get addToToday => 'Thêm vào kế hoạch hôm nay';

  @override
  String get addedToToday => 'Đã thêm vào kế hoạch hôm nay';

  @override
  String exerciseGroups(String value) {
    return 'Nhóm cơ chính: $value';
  }

  @override
  String exerciseStrains(String value) {
    return 'Tạo lực lên: $value';
  }

  @override
  String get exerciseStop =>
      'Nếu thấy đau, chóng mặt hoặc khó thở bất thường thì dừng lại.';

  @override
  String get prefsTitle => 'Bạn tập thế nào?';

  @override
  String get prefsExperience => 'Bạn đã tập tới đâu?';

  @override
  String get expNew => 'Mới bắt đầu';

  @override
  String get expSometimes => 'Thỉnh thoảng';

  @override
  String get expRegular => 'Đều đặn';

  @override
  String get prefsDays => 'Một tuần tập mấy ngày?';

  @override
  String daysValue(String value) {
    return '$value ngày';
  }

  @override
  String get prefsPlace => 'Bạn tập được ở đâu? (chọn được nhiều)';

  @override
  String get placeHome => 'Ở nhà';

  @override
  String get placeGym => 'Phòng gym';

  @override
  String get placeOutdoor => 'Ngoài trời';

  @override
  String get prefsSore => 'Chỗ đang đau cần tránh (nếu có)';

  @override
  String get soreKnee => 'Gối';

  @override
  String get soreBack => 'Lưng';

  @override
  String get soreShoulder => 'Vai';

  @override
  String get soreWrist => 'Cổ tay';

  @override
  String get prefsSafety =>
      'Bạn có bệnh tim, huyết áp cao, đang mang thai, hoặc từng đau ngực, choáng khi vận động không?';

  @override
  String get yes => 'Có';

  @override
  String get no => 'Không';

  @override
  String get prefsPrivacy =>
      'Các câu trả lời này được lưu theo tài khoản của bạn, để đổi máy hay cài lại vẫn còn.';

  @override
  String get sessionTitle => 'Đang tập';

  @override
  String sessionSet(String value) {
    return 'Hiệp $value';
  }

  @override
  String get sessionDone => 'Xong';

  @override
  String sessionRest(String value) {
    return 'Nghỉ $value giây';
  }

  @override
  String get sessionSkipRest => 'Bỏ qua';

  @override
  String get sessionFinish => 'Kết thúc buổi tập';

  @override
  String sessionSaved(int minutes) {
    return 'Đã lưu buổi tập $minutes phút.';
  }

  @override
  String get sessionNothing => 'Bạn đánh dấu ít nhất một hiệp đã tập nhé.';

  @override
  String get sessionLeave =>
      'Bỏ buổi tập này? Những gì đã đánh dấu sẽ không được lưu.';

  @override
  String get sessionLeaveAction => 'Bỏ buổi tập';

  @override
  String get energyLoseMeaning => 'Ăn ít hơn mức bạn đốt.';

  @override
  String get energyMaintainMeaning =>
      'Ăn ngang mức bạn đốt, không nhằm giảm hay tăng cân.';

  @override
  String energyCurrent(String value) {
    return 'Mốc ăn bạn đang đặt: $value kcal mỗi ngày.';
  }

  @override
  String get adviceEnough =>
      'Bạn ngủ đủ 7 giờ, mức người lớn được khuyên mỗi đêm.';

  @override
  String adviceShortTonight(String wake, String bed) {
    return 'Ít hơn 7 giờ, mức người lớn được khuyên ngủ mỗi đêm. Nếu mai vẫn dậy lúc $wake, tối nay thử đi ngủ trước $bed.';
  }

  @override
  String get adviceShort =>
      'Ít hơn 7 giờ, mức người lớn được khuyên ngủ mỗi đêm.';

  @override
  String get adviceLighter =>
      'Nếu hôm nay có tập, tab Tập sẽ gợi ý bản nhẹ hơn.';

  @override
  String get adviceTalk =>
      'Mấy ngày gần đây bạn ghi là không vui. Nói chuyện với người bạn tin cậy hoặc người có chuyên môn có thể giúp.';

  @override
  String get checksTitle => '7 ngày qua';

  @override
  String get checksLegend =>
      'Cột là giờ ngủ, vạch ngang là 7 giờ, khuôn mặt là tâm trạng.';

  @override
  String checksCompare(String enough, String short) {
    return 'Sau đêm ngủ đủ 7 giờ, tâm trạng bạn ghi trung bình $enough/5; sau đêm ngủ ít hơn là $short/5.';
  }

  @override
  String get focusCardio => 'Chạy, đạp xe';

  @override
  String get likeWalk => 'Đi bộ';

  @override
  String get likeRun => 'Chạy bộ';

  @override
  String get likeCycle => 'Đạp xe';

  @override
  String get likeSwim => 'Bơi';

  @override
  String get likeCardio => 'Nhảy dây, leo cầu thang, máy cardio';

  @override
  String get likeBodyweight => 'Hít đất, squat (không cần tạ)';

  @override
  String get likeWeights => 'Tạ và máy tập';

  @override
  String get likeSport => 'Thể thao, yoga';

  @override
  String get prefsLikes => 'Bạn thích tập gì? (bỏ trống là tập đủ loại)';

  @override
  String get prefsPlaceMissing => 'Chọn ít nhất một nơi.';

  @override
  String libraryCount(int count) {
    return 'Xem tất cả $count bài tập';
  }

  @override
  String get planTired =>
      'Đêm qua bạn ngủ ít hoặc không ngon, nên đây là bản nhẹ hơn.';

  @override
  String get planShowFull => 'Xem bản đầy đủ';

  @override
  String get planShowLight => 'Xem bản nhẹ';

  @override
  String get tiredToday =>
      'Đêm qua bạn ngủ ít hoặc không ngon, hôm nay nên tập nhẹ hơn.';

  @override
  String get planLighten => 'Chuyển sang bản nhẹ';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get errorGoogle =>
      'Chưa đăng nhập được bằng Google. Bạn thử lại hoặc dùng email nhé.';

  @override
  String get errorAccountNotLinked =>
      'Email này đã đăng ký bằng mật khẩu. Bạn đăng nhập bằng email và mật khẩu nhé.';

  @override
  String get planLightNote => 'Bản nhẹ: ít hiệp và ít phút hơn.';

  @override
  String get exNameIntervalRun => 'Chạy biến tốc';

  @override
  String get exHowIntervalRun =>
      'Chạy nhanh 1 phút rồi chạy chậm 2 phút, lặp lại. Khởi động trước 5 phút.';

  @override
  String get exNameBike => 'Đạp xe tại chỗ';

  @override
  String get exHowBike =>
      'Chỉnh yên ngang hông, đạp đều, tăng lực cản từ từ. Cần có xe đạp tập.';

  @override
  String get exNameWallPushUp => 'Hít đất dựa tường';

  @override
  String get exHowWallPushUp =>
      'Đứng cách tường một sải tay, chống tay ngang vai, hạ ngực vào tường rồi đẩy ra. Dễ nhất trong các kiểu hít đất.';

  @override
  String get exNameDiamondPushUp => 'Hít đất kim cương';

  @override
  String get exHowDiamondPushUp =>
      'Hai bàn tay chụm thành hình thoi dưới ngực, khuỷu sát thân, hạ xuống rồi đẩy lên.';

  @override
  String get exNameBurpee => 'Burpee';

  @override
  String get exHowBurpee =>
      'Ngồi xổm chống tay, bật chân ra sau, hạ ngực, đẩy lên, thu chân về rồi bật nhảy.';

  @override
  String get exNameClimber => 'Leo núi tại chỗ';

  @override
  String get exHowClimber =>
      'Ở tư thế chống đẩy, lần lượt kéo từng gối về phía ngực, giữ hông thấp.';

  @override
  String get exNameJumpingJack => 'Nhảy dang tay chân';

  @override
  String get exHowJumpingJack =>
      'Nhảy dang chân đồng thời đưa tay lên đầu, rồi nhảy khép lại.';

  @override
  String get exNamePullUp => 'Hít xà đơn';

  @override
  String get exHowPullUp =>
      'Treo người trên xà, siết lưng và kéo cằm qua xà, hạ xuống có kiểm soát.';

  @override
  String get exNameElliptical => 'Máy chạy elip';

  @override
  String get exHowElliptical =>
      'Đứng thẳng, đạp đều theo vòng elip, phối hợp tay. Ít dằn gối.';

  @override
  String get exNameRower => 'Máy chèo thuyền';

  @override
  String get exHowRower =>
      'Đạp chân trước, ngả lưng nhẹ rồi kéo tay về; trả về theo thứ tự ngược lại.';

  @override
  String get exNameRunWalk => 'Chạy xen kẽ đi bộ';

  @override
  String get exHowRunWalk =>
      'Chạy chậm 1 phút rồi đi bộ 2 phút, lặp lại. Hợp với người mới tập chạy.';

  @override
  String get dailyJobStudent => 'Học sinh, sinh viên';

  @override
  String get dailyJobOffice => 'Làm văn phòng';

  @override
  String get dailyJobDriver => 'Lái ô tô';

  @override
  String get dailyJobSales => 'Bán hàng, phục vụ';

  @override
  String get dailyJobTeacher => 'Giáo viên';

  @override
  String get dailyJobHome => 'Nội trợ, chăm con';

  @override
  String get dailyJobBuilder => 'Phụ hồ, bốc vác';

  @override
  String get dailyJobFarmer => 'Làm nông';

  @override
  String get dailyJobOther => 'Khác';

  @override
  String dailyJobLevel(String level) {
    return 'Tính gần đúng theo mức: $level.';
  }

  @override
  String get dailyJobWhich => 'Một ngày của bạn giống mức nào nhất?';

  @override
  String bmiValue(String value) {
    return 'BMI của bạn: $value';
  }

  @override
  String get bmiWithin =>
      'Cân nặng đang trong khoảng tham khảo so với chiều cao.';

  @override
  String get bmiAbove =>
      'Cân nặng đang cao hơn khoảng tham khảo so với chiều cao.';

  @override
  String bmiRange(int min, int max) {
    return 'Khoảng tham khảo cho chiều cao của bạn: $min–$max kg.';
  }

  @override
  String get bmiNote => 'BMI chỉ để tham khảo, không tách được cơ với mỡ.';

  @override
  String energySuggested(String title) {
    return '$title · Gợi ý';
  }

  @override
  String get goalConfirmMaleAge =>
      'Tôi đủ 18 tuổi và không có rối loạn ăn uống.';

  @override
  String get goalConfirmFemale =>
      'Tôi không mang thai và không có rối loạn ăn uống.';

  @override
  String get goalConfirmMale => 'Tôi không có rối loạn ăn uống.';

  @override
  String get aiMealLabel => 'Bạn đã ăn uống gì?';

  @override
  String get aiMealHint =>
      'Ghi cả số lượng, ví dụ: 4 viên há cảo, 1 ly cà phê sữa';

  @override
  String get aiMealButton => 'Để AI ước lượng calo';

  @override
  String get aiMealPrivacy =>
      'Câu bạn gõ được gửi cho Google (bản miễn phí): Google có thể dùng để cải thiện sản phẩm và người thật có thể đọc. Đừng ghi thông tin cá nhân.';

  @override
  String aiMealItem(String name, String value) {
    return '$name: khoảng $value kcal';
  }

  @override
  String get aiMealCheck =>
      'AI ước lượng, có thể sai. Bạn xem và sửa rồi hãy lưu.';

  @override
  String get aiMealNothing =>
      'Nori chưa nhận ra món nào. Bạn thử viết rõ hơn hoặc tự nhập bên dưới.';

  @override
  String get aiMealFailed => 'Chưa ước lượng được. Bạn tự nhập bên dưới nhé.';

  @override
  String get jobTextLabel => 'Bạn làm việc gì?';

  @override
  String get jobTextHint => 'Ví dụ: chạy xe máy giao hàng cả ngày';

  @override
  String get jobTextAsk => 'Để AI xếp mức';

  @override
  String get jobTextFirst => 'Bạn bấm “Để AI xếp mức” trước nhé.';

  @override
  String get jobTextYear => 'Bạn nhập năm sinh ở trên trước nhé.';

  @override
  String get jobTextFailed => 'Chưa xếp được. Bạn chọn mức giống nhất nhé.';

  @override
  String get jobTextChange => 'Tự chọn mức khác';

  @override
  String motionLabel(String name) {
    return 'Hình minh họa động tác $name';
  }

  @override
  String get motionNote => 'Hình minh họa đơn giản. Đau thì dừng.';

  @override
  String get exAvoidPushUp =>
      'Tránh: võng lưng, đẩy mông cao, khuỷu tay xòe ngang vai.';

  @override
  String get exAvoidKneePushUp =>
      'Tránh: gập ở hông, đẩy mông cao, đầu cúi xuống.';

  @override
  String get exAvoidSquat => 'Tránh: nhón gót, gối đổ vào trong, gù lưng.';

  @override
  String get exAvoidBridge => 'Tránh: ưỡn lưng quá mức, đẩy bằng mũi chân.';

  @override
  String get exAvoidLunge =>
      'Tránh: gối trước đổ vào trong, nghiêng người ra trước nhiều.';

  @override
  String get exAvoidCrunch => 'Tránh: kéo cổ bằng tay, bật người lên bằng đà.';

  @override
  String get exAvoidWallPushUp => 'Tránh: võng lưng, nhún vai lên tai.';

  @override
  String get exAvoidJumpingJack =>
      'Tránh: tiếp đất mạnh bằng gót, khóa thẳng gối.';

  @override
  String exerciseKcal(int kcal, int minutes, String weight) {
    return 'Ước tính khoảng $kcal kcal cho $minutes phút, với cân nặng $weight kg.';
  }

  @override
  String get exerciseKcalNoWeight =>
      'Nhập cân nặng ở tab Hồ sơ để xem ước tính calo.';

  @override
  String exercisePlannedKcal(int kcal) {
    return 'Ước tính đốt khoảng $kcal kcal';
  }

  @override
  String get remindersTitle => 'Nhắc nhở';

  @override
  String get remindersEntry => 'Tập luyện, bữa ăn, giờ ngủ…';

  @override
  String get remindersAll => 'Bật tất cả';

  @override
  String get remindersPhoneOnly =>
      'Nhắc nhở chỉ chạy trên điện thoại (Android, iPhone), bản này không bật được.';

  @override
  String get remindersDenied =>
      'Nori chưa được phép gửi thông báo. Mở Cài đặt của điện thoại để cho phép.';

  @override
  String get remindersFailed => 'Chưa đặt được lịch nhắc. Thử lại sau.';

  @override
  String get remindersNote =>
      'Chạm vào một dòng để đổi giờ. Điện thoại tự nhắc, kể cả khi không có mạng; giờ có thể lệch vài phút.';

  @override
  String get reminderWorkout => 'Tập luyện';

  @override
  String get reminderBreakfast => 'Bữa sáng';

  @override
  String get reminderLunch => 'Bữa trưa';

  @override
  String get reminderDinner => 'Bữa tối';

  @override
  String get reminderWater => 'Uống nước';

  @override
  String get reminderCheckIn => 'Giấc ngủ và tâm trạng';

  @override
  String get reminderBedtime => 'Giờ đi ngủ';

  @override
  String get reminderWeigh => 'Cập nhật cân nặng';

  @override
  String get reminderWorkoutBody =>
      'Đến giờ tập rồi. Mở Nori xem buổi hôm nay.';

  @override
  String get reminderMealBody => 'Ghi lại bữa này vào Nori nhé.';

  @override
  String get reminderWaterBody => 'Nghỉ tay một chút và uống nước nhé.';

  @override
  String get reminderCheckInBody =>
      'Đêm qua bạn ngủ thế nào, hôm nay bạn thấy sao?';

  @override
  String get reminderBedtimeBody => 'Sắp đến giờ ngủ bạn đã chọn.';

  @override
  String get reminderWeighBody =>
      'Nếu đã cân lại, cập nhật để Nori tính cho sát.';

  @override
  String get reminderEveryDay => 'Hằng ngày';

  @override
  String get reminderSunday => 'Chủ nhật';

  @override
  String get reminderNoWorkout => 'Chưa có lịch tập để nhắc';

  @override
  String get photoTake => 'Chụp món ăn';

  @override
  String get photoChoose => 'Chọn ảnh';

  @override
  String get photoRemove => 'Bỏ ảnh';

  @override
  String get photoOfMeal => 'Ảnh bữa ăn';

  @override
  String get photoUnreadable => 'Không hiển thị được ảnh này.';

  @override
  String get photoPrivacy =>
      'Ảnh được thu nhỏ rồi gửi cho Google (bản miễn phí) để ước lượng: Google có thể dùng và người thật có thể xem. Chỉ chụp đồ ăn, đừng để lộ người hay giấy tờ.';

  @override
  String get photoLooking => 'Đang xem ảnh…';

  @override
  String get photoNothing =>
      'AI chưa nhận ra món nào trong ảnh. Bạn tự nhập nhé.';

  @override
  String get photoPickerFailed =>
      'Không mở được máy ảnh hoặc ảnh. Kiểm tra quyền của Nori trong Cài đặt.';

  @override
  String get photoTooBig => 'Ảnh này quá lớn. Chọn ảnh khác nhé.';

  @override
  String get photoNotSaved =>
      'Đã lưu bữa ăn nhưng chưa lưu được ảnh. Mở bữa ăn để thêm lại.';

  @override
  String sleepRepeat(String bed, String wake) {
    return 'Giống lần trước ($bed – $wake)? Chạm một mức để ghi.';
  }

  @override
  String get avatarTake => 'Chụp ảnh';

  @override
  String get avatarChange => 'Đổi ảnh đại diện';

  @override
  String get reminderComeBack => 'Lâu chưa mở Nori';

  @override
  String get reminderComeBackBody =>
      'Mấy hôm rồi chưa gặp bạn. Ghé Nori một chút nhé.';

  @override
  String get reminderComeBackWhen => 'Sau 2, 5 và 10 ngày không mở';
}
