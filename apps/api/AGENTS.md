# apps/api — Next.js (chỉ API)

Rule chung ở `AGENTS.md` gốc. Backend là Next.js route handlers + TypeScript, cổng 4000. Không thêm Express hoặc NestJS.

- Route ở `src/app/api/<resource>/route.ts`, test đặt cạnh. Không có trang UI ở app này.
- Handler mỏng: parse input bằng schema trong `@nori/shared`, gọi service, trả JSON. Logic nghiệp vụ ở `src/server/<domain>/` (tạo khi cần).
- Chỉ import `@nori/shared` và `@nori/db`. Dữ liệu đi qua Drizzle.
- Lỗi trả cho client không chứa message của driver hay stack trace.
- Mọi route đụng dữ liệu người dùng phải xác thực và kiểm tra quyền sở hữu, có test cho trường hợp người khác truy cập.
- AI gọi qua một service phía server có adapter để đổi nhà cung cấp.
- Gates: `bun run verify`.
