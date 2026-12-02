# Agent learnings

Sau một sai lầm thật, thêm một mục ngắn để agent sau không lặp lại. Mới nhất ở trên.

Mẫu: ngày — vùng — sai gì — cách tránh.

- 2026-12-02 — nhập liệu tiếng Việt — bàn phím Telex biến `example.test` thành `ẽample.tét`, test widget không phát hiện được — ô email kiểm tra ASCII ngay trên app; form mới phải thử gõ trên máy ảo với bàn phím tiếng Việt.

- 2026-12-02 — dev server — đổi nhánh khi API đang chạy làm Next nạp lại config cũ, `/api/health/db` báo unreachable — khởi động lại server sau khi đổi nhánh.

- 2026-12-02 — build Android trên Windows — pub cache ở C: còn project ở D: làm Kotlin incremental compile lỗi "different roots" (Could not close incremental caches) — giữ `kotlin.incremental=false` trong `android/gradle.properties`; `flutter test` không bắt được lỗi này, đổi plugin native thì phải build thử app.

- 2026-12-02 — app icon — flutter_launcher_icons ghi nhầm AppIcon vào ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS — sau khi tạo icon, xem diff project.pbxproj và hoàn lại.

- 2026-12-01 — Flutter CLI trên Windows — nối output `flutter` vào `head` làm tool crash (broken pipe) — ghi output ra file rồi đọc.
