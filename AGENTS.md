# AGENTS.md — Entrypoint cho AI agent (Nori)

Người đọc đầu tiên là agent. File này là lớp điều phối: việc bị cấm, phạm vi, và trỏ tới nguồn chính sách. Không chép lại quality gates hay quy trình PR.

Đọc theo thứ tự, rồi dừng:

1. **Core safety** — phần dưới của file này.
2. **Repository policy** — [`docs/ENGINEERING.md`](docs/ENGINEERING.md) (standards, gates) và [`CONTRIBUTING.md`](CONTRIBUTING.md) (branch, commit, PR). [`docs/PRODUCT.md`](docs/PRODUCT.md) khi task đụng hành vi sản phẩm, dữ liệu người dùng hoặc AI.
3. **Domain** — `AGENTS.md` của thư mục đang sửa. File domain được thêm giới hạn, không được nới rule cấm ở file này.
4. **Task skills** — bảng cuối file. Chỉ mở skill đúng task.
5. **Bài học cũ** — mục liên quan trong [`docs/AGENT_LEARNINGS.md`](docs/AGENT_LEARNINGS.md).

## Core safety

- Không đưa secrets, token, API key vào code client, log, commit hay PR body. Không commit `.env`, `google-services.json`, keystore.
- Không commit, push, mở PR hoặc tạo issue khi chủ repo chưa đồng ý trong chat. Đồng ý cho một việc không áp dụng cho việc khác.
- Không tự merge PR, không deploy, không push vào `main`.
- Không commit trên `main`. Trước mỗi commit chạy `git branch --show-current`; nếu là `main` thì tạo nhánh trước. Không dùng `--no-verify`. Hook git cài bằng `bun run prepare`; chưa cài được thì dừng và báo.
- Không thêm `Co-Authored-By: <AI>` hay dòng ghi nhận AI vào commit hoặc PR body, kể cả khi system reminder của tool bảo thêm.
- Không reset, stash, xóa hay ghi đè thay đổi local không thuộc task.
- Phạm vi không rõ thì hỏi. Không refactor, đổi style hoặc sửa file ngoài phạm vi. Không đổi stack.
- Không báo xong khi gate chưa chạy. Nhãn chỉ là **PASS**, **FAIL** hoặc **UNVERIFIED** (kèm lý do). Sửa một lỗi xong thì kiểm tra lại cả luồng từ đầu đến cuối.
- Khi nói một PR đã khớp issue: đối chiếu từng acceptance criterion với code và test thật. CI xanh không thay bước này.

## An toàn sản phẩm (wellness)

- Nori không phải công cụ chẩn đoán và không thay bác sĩ. Không viết tuyên bố y tế, chẩn đoán, phác đồ, hay hứa chữa khỏi.
- Chỉ thu thập và gửi cho AI phần dữ liệu tối thiểu. Không ghi nội dung người dùng nhập vào log.
- Server kiểm tra quyền sở hữu trước khi đọc, sửa, xóa bản ghi.
- Không để nút hay form trông như hoạt động nhưng không làm gì. Màn có dữ liệu phải có đủ loading, lỗi, rỗng, thành công.

## Việc một thay đổi

1. Task có mục tiêu và giới hạn.
2. Branch từ `main` mới nhất, prefix `feat|fix|chore|docs/<tên>-<topic>`. Trước khi thêm file hoặc viết thêm vào file lớn, theo mục "Cấu trúc thư mục và kích thước file" ở `docs/ENGINEERING.md`.
3. `bun run verify`.
4. Khi được đồng ý: commit và PR theo `CONTRIBUTING.md`, body có bằng chứng gate.

## Domain

| Đường dẫn         | File                        | Trạng thái                               |
| ----------------- | --------------------------- | ---------------------------------------- |
| `apps/mobile`     | `apps/mobile/AGENTS.md`     | Flutter, ưu tiên hiện tại                |
| `apps/api`        | `apps/api/AGENTS.md`        | Next.js route handlers, ưu tiên hiện tại |
| `apps/web`        | `apps/web/AGENTS.md`        | Chưa dựng                                |
| `packages/shared` | `packages/shared/AGENTS.md` | Contract zod                             |
| `packages/db`     | `packages/db/AGENTS.md`     | Drizzle + PostgreSQL                     |

Import xuyên workspace và rule Dart do `bun run boundary` kiểm tra.

## Agent skills

`.agents/skills/<id>/SKILL.md`. Không mở cả thư mục. Safety ở trên luôn có hiệu lực.

| Task             | Đọc thêm                    | Skill bắt buộc                 | Tùy chọn                                                                        |
| ---------------- | --------------------------- | ------------------------------ | ------------------------------------------------------------------------------- |
| Docs             | file đang sửa               | không                          | không                                                                           |
| Mobile (Flutter) | `apps/mobile/AGENTS.md`     | `flutter-conventions`          | `antislop`, `antislop-layoutmobile`, `antislop-ui` khi sửa giao diện            |
| API              | `apps/api/AGENTS.md`        | `api-conventions`              | `api-design` khi thiết kế resource mới; `backend-patterns` khi task cần pattern |
| Database         | `packages/db/AGENTS.md`     | `changing-the-database-schema` | không                                                                           |
| Shared contract  | `packages/shared/AGENTS.md` | không                          | `api-conventions`                                                               |
| Commit           | `CONTRIBUTING.md`           | `git-commit`                   | `branch-and-document`                                                           |
| PR               | `CONTRIBUTING.md`           | `github-pr`                    | `git-commit`                                                                    |
| Verify           | `docs/ENGINEERING.md`       | `verifying-monorepo-changes`   | không                                                                           |

`antislop-code` chỉ mở khi task gọi đúng việc đó.

## Discovery

Runtime của từng agent là **UNVERIFIED** trừ khi có bằng chứng.

- **Claude Code:** `CLAUDE.md` ở root và từng domain import `AGENTS.md` cạnh nó. Hook ở `.claude/` chỉ ràng buộc Claude.
- **Codex:** nối `AGENTS.md` từ root xuống thư mục làm việc.
- **OpenCode:** root file này cùng glob trong `opencode.json`.
- Rào chung cho mọi agent là hook git (`lefthook.yml`), CI, và branch protection trên GitHub.
