# CONTRIBUTING.md

Chuẩn kỹ thuật ở [`docs/ENGINEERING.md`](docs/ENGINEERING.md); quy tắc agent ở [`AGENTS.md`](AGENTS.md). File này chỉ chứa quy trình.

## Cài đặt

```bash
bun install        # cũng cài hook git (lefthook)
bun run verify
```

## Branch

- `main` chỉ nhận thay đổi qua PR. Không commit hoặc push trực tiếp. Ngoại lệ duy nhất: lần push đầu tiên tạo `main` trên repo rỗng.
- Nhánh: `type/mô-tả-ngắn`, tạo từ `main` mới nhất, một chủ đề.
- Pull trước khi bắt đầu. PR merge xong thì xóa nhánh local và remote.

## Commit

Conventional Commits: `type(scope): mô tả`. Type: `feat fix chore docs refactor test perf style ci build revert`. Scope gợi ý: `mobile api web shared db ci agents docs`. Một commit một type. Không có dòng ghi nhận AI.

## Issue và PR

- Việc mới đáng kể thì mở issue trước (`task.md`), PR tham chiếu `Closes #N`. Sửa một dòng không cần.
- Thay đổi nhỏ (xóa, đổi tên) gộp chung một PR.
- PR vào `main` theo template, có output gate thật.
- Merge khi CI xanh trên commit cuối. Chủ repo merge, dùng squash.
- Agent không tự tạo issue, commit, push, PR khi chưa được đồng ý, và không bao giờ merge.

## Hook

| Lớp                                     | Chặn                                                                                |
| --------------------------------------- | ----------------------------------------------------------------------------------- |
| pre-commit                              | commit trên `main`, file secret, lỗi Biome, Dart chưa format                        |
| commit-msg                              | sai Conventional Commits, dòng ghi nhận AI                                          |
| pre-push                                | push vào `main` đã tồn tại                                                          |
| Claude Code (`.claude/hooks/guard.mjs`) | sửa file khi ở `main`, lệnh git ghi lịch sử trên `main`, `--no-verify`, push `main` |

Hook git không chặn mọi cách (ví dụ cherry-pick, revert). Branch protection trên GitHub mới là rào cuối; bật sau lần push đầu.
