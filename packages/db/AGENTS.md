# packages/db — Drizzle + PostgreSQL

- `src/schema.ts` là file schema duy nhất sửa tay. Không dùng Prisma, không `drizzle-kit push`.
- Migration sinh ra phải được đọc trước khi áp dụng; migration đã merge thì không sửa.
- Mọi bản ghi người dùng có chủ sở hữu, thời điểm (`withTimezone`) và đơn vị rõ ràng.
- Database là PostgreSQL trên Neon; `DATABASE_URL` nằm ở `.env` gốc. `bun run db:migrate` đổi database thật đó, nên đọc migration trước.
- Test dùng `useTestDb()` từ `@nori/db/testing`: PostgreSQL chạy trong tiến trình, áp đúng các migration.
- Đọc skill `changing-the-database-schema` trước khi đổi schema.
