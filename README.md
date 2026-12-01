# Nori

Wellness app: ghi lại tâm trạng, ăn uống, giấc ngủ, vận động và nhận gợi ý AI. Không phải công cụ y tế.

| Thư mục           | Nội dung               |
| ----------------- | ---------------------- |
| `apps/mobile`     | Flutter                |
| `apps/api`        | Next.js API, cổng 4000 |
| `apps/web`        | Next.js, chưa dựng     |
| `packages/shared` | contract zod           |
| `packages/db`     | Drizzle + PostgreSQL   |

## Yêu cầu

Bun (phiên bản ở `.bun-version`), Flutter 3.47+, Docker.

## Chạy

```bash
bun install
cp .env.example .env
cp .env.example apps/api/.env.local
docker compose up -d postgres
bun run dev:api
```

Kiểm tra: `http://localhost:4000/api/health` và `/api/health/db`.

```bash
cd apps/mobile
flutter pub get
flutter run
```

Kiểm tra trước khi commit: `bun run verify`.

Quy tắc: [`AGENTS.md`](AGENTS.md), [`CONTRIBUTING.md`](CONTRIBUTING.md), [`docs/`](docs).
