# apps/mobile — Flutter

Rule chung ở `AGENTS.md` gốc. Ứng dụng này bắt buộc dùng Flutter; không thêm framework mobile khác.

## Cấu trúc

| Đường dẫn | Nội dung |
|---|---|
| `lib/main.dart`, `lib/app.dart` | khởi động, `MaterialApp` |
| `lib/theme/` | màu và theme (sáng và tối; mọi tab dùng chung) — nơi duy nhất được viết `Color(0x…)` |
| `assets/images/` | logo; đổi logo thì chạy lại `dart run flutter_launcher_icons` |
| `lib/widgets/` | widget dùng chung (linh vật, form, dòng bản ghi); hiệu ứng dùng lại ở `widgets/motion/` |
| `lib/l10n/app_vi.arb` | mọi chuỗi giao diện |
| `lib/features/<tính năng>/` | `models/`, `storage/`, `widgets/`, trang (tạo khi cần) |
| `lib/api/` | địa chỉ API (`--dart-define=API_URL=…`) và client gọi dữ liệu |

Token đăng nhập chỉ lưu bằng `flutter_secure_storage` (`features/auth/storage/`), không dùng `shared_preferences`. Lựa chọn giao diện (không bí mật) lưu bằng `shared_preferences` ở `features/settings/storage/`.

## Bắt buộc

- Chỉ `*_storage.dart` được import `shared_preferences`. UI gọi lớp Storage (pattern Lab 9, `docs/LABS.md`).
- Màu đọc qua `Theme.of(context)`. Không `Colors.xxx` hay `Color(0x…)` ngoài `lib/theme/`. Ngoại lệ: linh vật dùng màu thương hiệu trong `AppColors`.
- Chuỗi hiển thị nằm trong `app_vi.arb`, đọc qua `AppLocalizations`. Tiếng Anh thêm sau bằng `app_en.arb`.
- Sau `await` phải kiểm tra `mounted` trước khi dùng `context` hoặc `setState`.
- Thiết kế cho màn hình điện thoại trước; không tràn khi chữ phóng to.
- Hiệu ứng phải tôn trọng `MediaQuery.disableAnimationsOf(context)`; hiệu ứng lặp vô hạn cần test không treo ở `pumpAndSettle`.
- App chỉ nói chuyện với server qua HTTP. Contract nguồn ở `packages/shared`; model Dart phải khớp và có test parse JSON.
- Secret không nằm trong app. Mọi thứ đóng gói trong app đều đọc được.
- Package mới cần lý do trong PR.

## Gates

`flutter pub get`, `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test` — đều chạy trong `bun run verify`.
