# packages/shared — contract HTTP

- Nguồn sự thật của payload API: schema zod và `z.infer`. Không khai báo lại type ở nơi khác trong TypeScript.
- Không import package `@nori/*` khác; không phụ thuộc Next.js hay database.
- Đổi contract thì cập nhật model Dart tương ứng trong `apps/mobile` cùng thay đổi.
