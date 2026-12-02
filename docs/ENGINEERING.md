# Engineering Standards

Nguồn sự thật cho coding standards và quality gates. Quy trình ở [`CONTRIBUTING.md`](../CONTRIBUTING.md); quy tắc agent ở [`AGENTS.md`](../AGENTS.md). Ba file không lặp nội dung nhau.

## Stack đã chốt

| Phần         | Công nghệ                                                                  |
| ------------ | -------------------------------------------------------------------------- |
| Mobile       | Flutter                                                                    |
| API          | Next.js route handlers, TypeScript                                         |
| Web (sau)    | Next.js, TypeScript, GSAP, Three.js                                        |
| Hiệu ứng app | Flutter: `CustomPainter` + `Ticker`; hình vẽ bằng code, không thêm package |
| Database     | PostgreSQL, Drizzle ORM                                                    |
| Tooling      | Bun workspaces, Biome, lefthook, commitlint                                |

Deploy dự kiến: Render (chương 0 của khóa học). Chưa cấu hình. Đăng nhập, AI provider chưa chốt.

## Coding standards

- TypeScript strict (`tsconfig.base.json`). Không `any` nếu không ghi lý do.
- Biome là formatter và linter duy nhất cho JS/TS; `dart format` và `flutter analyze` cho Dart.
- Line ending LF.
- Package scope `@nori/*`. Test TS đặt cạnh module; test Dart ở `apps/mobile/test/` theo cùng cây thư mục.
- Mã nguồn và tên biến tiếng Anh; giao diện tiếng Việt qua file l10n.
- Màu là token có tên. Không hardcode màu ngoài file token.

## Cấu trúc thư mục và kích thước file

- Chia theo chức năng, không theo loại file. Thứ dùng từ hai vùng trở lên đặt ở thư mục chung của domain.
- File mới tối đa 200 dòng (không tính test); vượt thì tách theo trách nhiệm.
- File đang vượt 200 dòng không được dài thêm.
- Thư mục tối đa 10 file nguồn; đầy thì chia con trước khi thêm.
- Không tạo thư mục tên chung chung (`misc/`, `helpers/`).
- Tìm trước khi tạo: có sẵn thì dùng lại hoặc mở rộng.
- Di chuyển file là thay đổi riêng, dùng `git mv`.
- Giữ một file vượt giới hạn thì ghi lý do trong PR.

## Test

Test phải assert hành vi thật. Không `expect(true).toBe(true)`, không pass vô điều kiện. Sửa bug thì thêm test tái hiện.

## Quality gates

`bun run verify` (`scripts/verify.sh`):

| Gate            | Lệnh                                                       | PASS khi                                                    |
| --------------- | ---------------------------------------------------------- | ----------------------------------------------------------- |
| Lint            | `bun run lint`                                             | Biome không lỗi                                             |
| Boundary        | `bun run boundary`                                         | đúng hướng import; rule Dart về màu và `shared_preferences` |
| Typecheck       | `bun run typecheck`                                        | shared, db, api                                             |
| Test            | `bun run test`                                             | 0 fail                                                      |
| Build           | `bun run build`                                            | Next.js build xong                                          |
| Flutter deps    | `flutter pub get`                                          | exit 0                                                      |
| Dart format     | `dart format --output=none --set-exit-if-changed lib test` | không file nào cần format                                   |
| Flutter analyze | `flutter analyze`                                          | 0 issue                                                     |
| Flutter test    | `flutter test`                                             | 0 fail                                                      |

Máy không có Flutter: các gate Flutter là **UNVERIFIED**, và `verify` trả lỗi. CI chạy đủ cả hai nhóm.

Chạy app trên máy ảo hoặc máy thật không nằm trong gate; muốn báo "chạy được" thì phải chạy thật.

## Definition of Done

1. Đúng phạm vi đã thống nhất.
2. Mọi gate PASS, có output thật làm bằng chứng.
3. CI xanh trên commit cuối.
4. Không secret.
5. Docs không mâu thuẫn với code.

## Phiên bản

Bun pin ở `.bun-version`. CI pin Flutter 3.47.9; đổi thì sửa `.github/workflows/ci.yml` và dòng này.
