# packages/db — Drizzle + PostgreSQL

- `src/schema.ts` là file schema duy nhất sửa tay. Không dùng Prisma, không `drizzle-kit push`.
- Migration sinh ra phải được đọc trước khi áp dụng; migration đã merge thì không sửa.
- Mọi bản ghi người dùng có chủ sở hữu, thời điểm (`withTimezone`) và đơn vị rõ ràng.
- Chạy local: `docker compose up -d postgres`, rồi `bun run db:migrate`.
- Đọc skill `changing-the-database-schema` trước khi đổi schema.
