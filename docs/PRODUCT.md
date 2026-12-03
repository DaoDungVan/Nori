# Nori — phạm vi sản phẩm

Nori giúp người dùng cá nhân ghi lại dữ liệu hằng ngày, hiểu thói quen của mình và cải thiện từng bước nhỏ. Đây là sản phẩm wellness, không phải công cụ y tế.

## Trọng tâm

App mobile là sản phẩm chính, đề tài là sức khỏe. Trọng tâm: **vận động** và **chế độ ăn (thâm hụt calo)**. Giấc ngủ và tâm trạng là phụ.

## Bốn mảng

| Mảng             | Người dùng ghi                                   |
| ---------------- | ------------------------------------------------ |
| Vận động (chính) | loại, thời lượng, nhóm cơ, ghi chú; xem động tác |
| Ăn uống (chính)  | bữa ăn, calo nạp so với mục tiêu thâm hụt        |
| Giấc ngủ (phụ)   | giờ ngủ, giờ dậy, chất lượng                     |
| Tâm trạng (phụ)  | cảm xúc, thời điểm, ghi chú, thẻ tùy chọn        |

## Nền tảng và vai trò

| Nơi       | Ai         | Việc                                                |
| --------- | ---------- | --------------------------------------------------- |
| App       | người dùng | theo dõi sức khỏe (chính)                           |
| Web (sau) | người dùng | xem dữ liệu của mình nếu muốn dùng trên trình duyệt |
| Web (sau) | quản trị   | quản trị hệ thống và nội dung                       |

Đề xuất, chờ chủ repo duyệt: quản trị không đọc dữ liệu sức khỏe cá nhân của người dùng.

## Chuyển động và hình cơ

- Linh vật lá chuyển động, tạo cảm giác thân thiện.
- Hình cơ thể người 2D (mặt trước, mặt sau), làm nổi nhóm cơ theo bài tập. Mục đích minh họa, không phải tư vấn y khoa.
- App: animation sẵn có của Flutter, `CustomPainter` và `Ticker`; linh vật vẽ bằng code (`lib/widgets/mascot/`); hình cơ 2D vẽ bằng code (`features/exercise/widgets/`); hướng thiết kế ở [`DESIGN.md`](DESIGN.md). Web dùng GSAP và Three.js.
- Tôn trọng cài đặt giảm chuyển động; hiệu ứng không được chặn thao tác.
- Hình, mô hình và animation lấy từ ngoài phải có giấy phép cho phép dùng, ghi nguồn trong repo.

## MVP đề xuất

Dashboard và check-in nhanh; bốn nhật ký (sửa, xóa được); lịch sử và xu hướng theo ngày, tuần; gợi ý AI dựa trên dữ liệu đã nhập. Ưu tiên một luồng chạy thật hơn nhiều màn hình trưng bày.

## Thâm hụt calo — giới hạn an toàn

- Calo tiêu hao và nạp vào đều là ước tính, phải ghi rõ.
- Không gợi ý mức ăn quá thấp, không khuyến khích nhịn ăn hay giảm cân nhanh. Ngưỡng cụ thể lấy từ nguồn uy tín khi triển khai và ghi nguồn.
- Không áp mục tiêu thâm hụt cho trẻ em, phụ nữ mang thai hoặc người có rối loạn ăn uống; khuyên hỏi người có chuyên môn.
- Ngôn ngữ không phán xét khi vượt mục tiêu.
- Server không nhận mục tiêu dưới **1200 kcal/ngày**: cận dưới của khoảng khuyến nghị trong [hướng dẫn AHA/ACC/TOS 2013](https://pmc.ncbi.nlm.nih.gov/articles/PMC5819889/). Hằng số ở `packages/shared/src/nutrition.ts`.
- Đặt mục tiêu phải kèm xác nhận (đủ 18 tuổi, không mang thai, không rối loạn ăn uống). Chỉ lưu thời điểm xác nhận, không lưu các tình trạng này.

## Ước tính calo theo cơ thể

- Người dùng mới nhập chiều cao, cân nặng, năm sinh, giới tính và mức vận động thường ngày trước khi vào app. Chỉ dùng để ước tính; sửa và xóa được ở Hồ sơ.
- Server tính (`apps/api/src/server/body/energy.ts`): lúc nghỉ theo Mifflin-St Jeor 1990; nhân hệ số vận động 1,2 / 1,375 / 1,55 (lựa chọn gần đúng, chưa tính buổi tập vì app cộng riêng); giảm cân là bớt 500 kcal theo hướng dẫn AHA/ACC/TOS 2013, không dưới 1200.
- Dưới 18 tuổi: không đưa con số nào. Thiếu cân (BMI dưới 18,5): không đề xuất giảm.
- Màn kết quả hiện BMI và khoảng cân tham khảo (BMI 18,5–22,9). Từ 23 thì ghi “cao hơn khoảng tham khảo” và gợi ý giảm cân; trong khoảng thì gợi ý giữ cân. Mốc 23 là điểm hành động y tế công cộng của WHO cho người châu Á ([Lancet 2004](https://pubmed.ncbi.nlm.nih.gov/14726171/)). Chỉ gợi ý, không chọn sẵn.
- BMI không tách được cơ với mỡ và không cho biết thiếu chất: app không kết luận gì về dinh dưỡng từ chiều cao, cân nặng.
- Câu hỏi sinh hoạt hằng ngày là chọn nghề, xếp gần đúng vào ba mức; chọn “Khác” thì gõ công việc, AI xếp mức và người dùng đổi được; AI không dùng được (dưới 19 theo năm sinh, chưa có khóa, lỗi) thì tự chọn mức. Server chỉ lưu mức, tên nghề lưu trên máy.
- Ô xác nhận ở màn này chỉ hỏi tuổi khi năm sinh chưa chắc đủ 18, và chỉ hỏi mang thai với nữ.
- Không chọn sẵn mục tiêu cho người dùng; đặt mục tiêu vẫn phải xác nhận.
- Server từ chối mục tiêu của người dưới 18, và mục tiêu thấp hơn mức giữ cân của người thiếu cân.

## AI ước lượng bữa ăn

- Người dùng kể đã ăn uống gì; model tách món và đoán calo, điền vào form. Không tự lưu: người dùng xem, sửa rồi mới lưu. Màn hình ghi rõ đây là AI ước lượng, có thể sai.
- Mỗi món ghi kèm khẩu phần model đã tính để người dùng đối chiếu.
- Cùng model còn xếp công việc người dùng gõ (tối đa 100 ký tự) vào mức vận động.
- Chỉ gửi câu người dùng gõ (tối đa 300 ký tự), không kèm thông tin tài khoản; không ghi câu đó vào log.
- Model: Gemini (`GEMINI_API_KEY`, đổi bằng `GEMINI_MODEL`). Bản miễn phí cho Google dùng nội dung để cải thiện sản phẩm, người có thể đọc: chỉ dùng dữ liệu thử, và màn nhập có ghi cảnh báo. Trước khi cho người dùng thật phải chuyển bản trả phí hoặc model khác.
- Chỉ mở cho người chắc chắn đã đủ 18 tuổi theo năm sinh ([điều khoản](https://aistudio.google.com/docs/terms)).
- Chưa giới hạn số lượt theo tài khoản; hết hạn mức thì app báo và người dùng tự nhập.

## Bài tập và lịch tập

- Cả 39 bài có hình người cử động giữa hai tư thế (vẽ đơn giản trong app, chưa được huấn luyện viên duyệt); tám bài không cần dụng cụ thêm một dòng lỗi hay mắc. Tôn trọng chế độ giảm chuyển động.
- Màn bài tập hiện calo ước tính cho 15 phút, lúc đang tập hiện cho phần đã lên kế hoạch; chưa có cân nặng thì không đưa số.
- Thư viện 39 bài (đi bộ, chạy, đạp xe, bơi, hít đất và bài không cần tạ, tạ và máy, thể thao, yoga) là **dữ liệu mẫu** trong app. Độ nặng (MET) là giá trị gần đúng theo Compendium of Physical Activities 2011, chưa đối chiếu từng bài.
- Lịch gợi ý dựa trên: mức đã tập, số ngày mỗi tuần, các nơi tập được, môn thích, chỗ đang đau. Từ 3 ngày mỗi tuần thì buổi sức mạnh và buổi chạy, đạp xe, bơi xen kẽ. Người mới không được gợi ý bài khó; bài tạo lực lên chỗ đau bị loại.
- Ngày nghỉ vẫn xem được buổi kế tiếp để tập nếu muốn.
- Đêm trước ngủ dưới 6 giờ hoặc ngủ tệ (mức 1–2) thì gợi ý bản nhẹ: bớt một hiệp, ít phút hơn, không có bài khó. Người dùng vẫn chọn được bản đầy đủ. Mốc 6 giờ là quy tắc của app, không phải khuyến cáo y khoa. Hôm đó tab Tập và màn bài tập nhắc tập nhẹ hơn; kế hoạch bắt đầu bằng cách thêm bài là bản nhẹ, kế hoạch có sẵn thì có nút chuyển. Ngủ dưới 7 giờ thì giờ nên đi ngủ tối nay tính lùi 7 giờ từ giờ vừa dậy.
- Trả lời "Có" cho câu hỏi bệnh tim, huyết áp cao, mang thai, đau ngực hoặc choáng khi vận động thì không tự lên lịch, khuyên hỏi bác sĩ. Không lưu cụ thể bệnh nào.
- Câu trả lời, bài yêu thích và kế hoạch hôm nay chỉ lưu trên máy, tách theo tài khoản; đổi máy thì không theo sang. Kế hoạch chỉ dùng trong đúng ngày đó. Buổi tập đã lưu mới lên server.
- Calo buổi tập: (MET − 1) × cân nặng × giờ, trừ 1 để không tính phần nghỉ hai lần. Chưa có cân nặng thì không ghi calo.

## Sau khi ghi giấc ngủ và tâm trạng

- Giấc ngủ được so với mức từ 7 giờ mỗi đêm cho người lớn ([đồng thuận AASM và Sleep Research Society, 2015](https://pubmed.ncbi.nlm.nih.gov/25979105/)).
- Trong 7 ngày có từ 3 ngày ghi tâm trạng "Không vui" hoặc "Rất tệ" thì nhắc nhẹ nên nói chuyện với người tin cậy hoặc người có chuyên môn. Không chẩn đoán.
- Biểu đồ 7 ngày hiện khi có dữ liệu từ 2 ngày. So sánh tâm trạng sau đêm ngủ đủ và ngủ ít chỉ hiện khi mỗi nhóm có từ 2 ngày, và chỉ nêu con số, không kết luận nguyên nhân.
- Toàn bộ là quy tắc viết sẵn, không dùng AI.

## AI

- Lớp hỗ trợ, không phải trung tâm.
- Nói rõ cho người dùng dữ liệu nào được gửi đi.
- Dữ liệu ít thì nói là chưa đủ, không suy diễn.
- Ngôn ngữ trung tính, không phán xét, không chẩn đoán hay chỉ dẫn điều trị.
- Ghi rõ đây là gợi ý wellness, không phải ý kiến y khoa.

## Quyền riêng tư

Chỉ hỏi dữ liệu thật sự cần. Dữ liệu tách theo tài khoản ở server. Có cách sửa và xóa. Dữ liệu demo tách rõ khỏi dữ liệu thật.

## Ngôn ngữ và giao diện

Giao diện tiếng Việt, sẵn cấu trúc thêm tiếng Anh. Linh vật là chiếc lá (`apps/mobile/assets/images/nori-logo.png`). Bộ màu lấy từ logo: mint `#76B9A2`, teal `#218C78`, ink `#00282C`, khai báo ở `apps/mobile/lib/theme/app_colors.dart`.

## Tài khoản và dữ liệu

- Đăng nhập bằng **Better Auth** chạy trong `apps/api`: email + mật khẩu, và Google (bật khi đã cấu hình OAuth client). App gửi bearer token.
- Database là **PostgreSQL trên Neon**. Không dữ liệu giả.
- Đã có ở server: tài khoản, bữa ăn, buổi tập, mục tiêu calo, tâm trạng, giấc ngủ, số đo cơ thể. Ghi chú và thẻ của tâm trạng chưa có trên app.
- Chưa có: xác minh email, quên mật khẩu, xóa tài khoản.

## Chưa chốt

Nhà cung cấp AI, thiết kế cuối.

## Deploy

API chạy trên Vercel (gói Hobby, chỉ dùng phi thương mại), vùng Singapore, cùng vùng với Neon.
