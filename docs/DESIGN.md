# Thiết kế Nori

Nguồn hướng thiết kế cho các skill `antislop*`. Chủ repo chọn ngày 2026-12-02.

Dial: ENERGY 3 / RHYTHM 2 / MOTION 3

## Ba tab

- **Hôm nay:** thanh chọn ngày; ba lá nhỏ bằng nhau theo dáng logo, mực nước là số thật; một dòng phép tính "mục tiêu (+ tập) − đã ăn = còn lại" để thấy các số từ đâu ra; một câu tóm tắt buổi tập; danh sách "Trong ngày" gộp bữa ăn và buổi tập: ô biểu tượng theo màu, tên và loại ở bên trái, con số và giờ ở bên phải. Chạm một dòng để xem chi tiết, từ đó mới sửa hoặc xóa (xóa luôn hỏi lại). Danh sách buổi tập ở tab Tập dùng đúng kiểu dòng này.
- **Tập:** cùng nền và token màu với các tab khác; hình người phẳng 2D, mặt trước và mặt sau cạnh nhau, nhóm cơ đã tập phát sáng (chủ repo đã thử bản 3D và bỏ ngày 2026-12-02).
- **Hồ sơ:** linh vật, mục tiêu calo, chọn giao diện, đăng xuất.

Thanh tab là một khối nổi gồm ba tab rộng bằng nhau, đều có tên; mảng màu trượt tới tab đang chọn. nút "+" tròn bên cạnh để thêm bữa ăn hoặc buổi tập vào ngày đang xem.

## Màu của từng số liệu

Mỗi số liệu giữ một màu ở mọi chỗ nó xuất hiện: xanh lá là calo còn lại, hổ phách là ăn uống, xanh dương là tập luyện. Khai báo ở `lib/theme/leaf_colors.dart`.

## Sáng và tối

Người dùng chọn Sáng, Tối hoặc Theo hệ thống (mặc định) ở Hồ sơ; lựa chọn lưu trên máy (`lib/features/settings/`). Bản sáng là bản chính, khớp với màu linh vật.

## Phẳng, theo nét linh vật

Mảng màu phẳng, bo tròn, màu lấy từ linh vật. Không gradient, không đổ bóng, không cạnh nổi ở nút, thẻ và thanh tab (chủ repo đã thử kiểu nổi khối và bỏ ngày 2026-12-02). Viền mực đậm chỉ dùng cho linh vật và các chiếc lá. Nút ở `lib/theme/button_faces.dart`, thẻ ở `lib/widgets/soft_card.dart`.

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

Màn chờ lúc mở app giữ tối thiểu 1,6 giây để thấy lời chào. Trang đã mở được giữ nguyên, không dựng lại khi quay về.

Mọi chuyển động tắt khi máy bật giảm chuyển động (`MediaQuery.disableAnimationsOf`), và không chặn thao tác.

## Tránh

Gradient hoặc ánh sáng không có việc để làm; icon trang trí; số liệu bịa.
