# Thiết kế Nori

Nguồn hướng thiết kế cho các skill `antislop*`. Chủ repo chọn ngày 2026-12-02.

Dial: ENERGY 3 / RHYTHM 2 / MOTION 3

## Lần đầu vào app

Người chưa có số đo gặp màn "Cho Nori biết về bạn" trước: nhập số đo, xem mỗi ngày đốt khoảng bao nhiêu, rồi chọn giảm cân hoặc giữ cân (hoặc để sau). Nếu không hỏi được server thì vào thẳng app, không khóa người dùng ở ngoài.

## Ba tab

- **Hôm nay:** lời chào và thanh chọn ngày; một Nori lớn chứa nước (mực nước là calo còn lại) cạnh một con số thật to, dưới đó là ba ô "mục tiêu, đã ăn, đã tập" để thấy con số từ đâu ra; thẻ tâm trạng và giấc ngủ (năm mặt Nori, chạm một lần là ghi tâm trạng; giấc ngủ ghi giờ đi ngủ, giờ dậy, ngủ ngon hay không, tính cho ngày thức dậy; dưới đó là lời nhắc ngắn theo dữ liệu vừa ghi và biểu đồ 7 ngày: cột giờ ngủ, vạch 7 giờ, mặt Nori là tâm trạng); thẻ bữa ăn chia theo sáng, trưa, tối, phụ, bữa chưa ghi hiện "Chưa ghi" và nút thêm đúng bữa đó; thẻ tập luyện và một câu tóm tắt buổi tập; biểu đồ 7 ngày (ngày không ghi để trống, không tính là 0); "Món bạn hay ăn" (tên đã ghi từ 2 lần trong 30 ngày) thêm lại bằng một chạm. Chạm một dòng để xem chi tiết, từ đó mới sửa hoặc xóa (xóa luôn hỏi lại). Danh sách buổi tập ở tab Tập dùng đúng kiểu dòng này.
- **Tập:** trên cùng là "Lịch tập" (tuần T2–CN, mỗi ngày tập gì, buổi gợi ý của hôm nay hoặc buổi kế tiếp, nút xem cả thư viện) và "Kế hoạch hôm nay"; "Bắt đầu tập" mở màn có đồng hồ, đánh dấu từng hiệp, đếm nghỉ 60 giây, kết thúc thì lưu thành một buổi tập. Bên dưới: cùng nền và token màu với các tab khác; hình người phẳng 2D, mặt trước và mặt sau cạnh nhau, nhóm cơ đã tập phát sáng (chủ repo đã thử bản 3D và bỏ ngày 2026-12-02).
- **Hồ sơ:** linh vật, chiều cao và cân nặng, mục tiêu calo, chọn giao diện, đăng xuất.

Thanh tab là một khối nổi gồm ba tab rộng bằng nhau, đều có tên; mảng màu trượt tới tab đang chọn. nút "+" tròn bên cạnh để thêm bữa ăn hoặc buổi tập vào ngày đang xem.

## Web làm sau, bố cục riêng

Web là trang riêng bằng Next.js (`apps/web`, chưa dựng): cùng server, dữ liệu và phong cách Nori, nhưng bố cục khác app, không chép lại. Chạy app Flutter trong Chrome chỉ để xem thử, đó không phải web (chủ repo chốt ngày 2026-12-02: làm app trước).

## Màn rộng

Bố cục app đổi theo độ rộng (`lib/widgets/breakpoints.dart`): từ 960 px có menu bên trái và màn Hôm nay chia hai cột; hẹp hơn dùng thanh tab nổi và một cột. Quay lại app thì dữ liệu tải lại.

## Chữ

Be Vietnam Pro, đóng gói trong app (`assets/fonts/`, giấy phép SIL OFL).

## Khi ăn quá mục tiêu

Số to đổi thành "+X" màu hổ phách, Nori cạn nước và đổi vẻ mặt theo mức vượt: miệng ngang, rồi miệng tròn ngạc nhiên, rồi lo lắng. Không khóc, không giận, để không thành trách móc. Thẻ nhắc mạnh dần theo phần vượt so với mục tiêu (`lib/features/nutrition/over_target.dart`): đến 10% nhắc nhẹ; 10–25% viền đậm và biểu tượng cảnh báo; trên 25% tô đậm và hiện hộp thoại một lần ngay khi hôm nay vừa chạm mức đó. Ba ngưỡng là lựa chọn sản phẩm, không phải chỉ số y tế. Lời nhắc không phán xét, không khuyên nhịn ăn hay tập bù.

## Màu của từng số liệu

Mỗi số liệu giữ một màu ở mọi chỗ nó xuất hiện: xanh lá là calo còn lại, hổ phách là ăn uống, xanh dương là tập luyện. Khai báo ở `lib/theme/leaf_colors.dart`.

## Sáng và tối

Người dùng chọn Sáng, Tối hoặc Theo hệ thống (mặc định) ở Hồ sơ; lựa chọn lưu trên máy (`lib/features/settings/`). Bản sáng là bản chính, khớp với màu linh vật.

## Phẳng, theo nét linh vật

Mảng màu phẳng, bo tròn, màu lấy từ linh vật. Không gradient, không đổ bóng, không cạnh nổi ở nút, thẻ và thanh tab (chủ repo đã thử kiểu nổi khối và bỏ ngày 2026-12-02). Viền mực đậm chỉ dùng cho linh vật (kể cả Nori chứa nước). Nút ở `lib/theme/button_faces.dart`, thẻ ở `lib/widgets/soft_card.dart`.

## Chuyển động và lý do

| Chuyển động                                                | Để làm gì                             |
| ---------------------------------------------------------- | ------------------------------------- |
| Mặt nước sóng sánh, chạm thì gợn                           | mực nước là số liệu; chạm có phản hồi |
| Vuốt lá thì nước dồn                                       | cho thấy đây là vật chạm được         |
| Nút co khi bấm, mảng màu trượt theo tab                    | biết đã bấm và đang ở đâu             |
| Linh vật giơ tay vẫy ở màn chờ lúc mở app                  | chào người dùng, báo app đang tải     |
| Số đếm tới giá trị mới                                     | thấy được thay đổi sau khi lưu        |
| Cơ đã tập sáng nhịp nhàng                                  | thấy ngay nhóm nào đã tập             |
| Nội dung hiện lần lượt; trang mới trượt vào theo hướng tab | giữ mạch khi đổi màn                  |
| Đổi đăng nhập/đăng ký: ô tên trượt mở, chữ mờ chuyển       | màn không giật, chữ đã gõ còn nguyên  |

Màn chờ lúc mở app giữ tối thiểu 1,6 giây để thấy lời chào. Trang đã mở được giữ nguyên, không dựng lại khi quay về.

Mọi chuyển động tắt khi máy bật giảm chuyển động (`MediaQuery.disableAnimationsOf`), và không chặn thao tác.

## Tránh

Gradient hoặc ánh sáng không có việc để làm; icon trang trí; số liệu bịa.
