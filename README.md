# Nori

<p align="center"><img src="apps/mobile/assets/images/nori-logo.png" alt="Linh vật Nori" width="160"></p>

Ứng dụng theo dõi sức khỏe cá nhân và xây dựng thói quen lành mạnh, có AI hỗ trợ phân tích. **App mobile (Flutter) là sản phẩm chính**; web cho người dùng và quản trị làm sau.

> Nori là sản phẩm wellness. Nó **không** chẩn đoán bệnh, không đưa phác đồ điều trị và không thay thế bác sĩ.

**Hiện trạng:** app đã đăng nhập, ghi bữa ăn, buổi tập, mục tiêu calo và lưu lên server. Chưa phát hành. Xem [Tiến độ](#tiến-độ).

## Mục lục

- [Đề tài](#đề-tài)
- [Chức năng](#chức-năng)
- [Kiến trúc](#kiến-trúc)
- [Công nghệ](#công-nghệ)
- [Cấu trúc thư mục](#cấu-trúc-thư-mục)
- [Tiến độ](#tiến-độ)
- [Cài đặt và chạy](#cài-đặt-và-chạy)
- [Kiểm tra chất lượng](#kiểm-tra-chất-lượng)
- [Quy trình làm việc](#quy-trình-làm-việc)
- [Xử lý sự cố](#xử-lý-sự-cố)

## Đề tài

### Vấn đề

- Dữ liệu sức khỏe bị rời rạc: vận động, ăn uống, giấc ngủ, tâm trạng ghi mỗi thứ một nơi.
- Không có ai giúp nhìn lại dữ liệu để thấy xu hướng và gợi ý phù hợp với từng người.
- Thiếu nhắc nhở và động lực để duy trì thói quen tốt.

### Mục tiêu

Gom dữ liệu sức khỏe hằng ngày vào một nơi, giúp người dùng hiểu thói quen của mình và cải thiện bằng những bước nhỏ, dễ duy trì.

### Đối tượng

Người dùng cá nhân muốn theo dõi và cải thiện sức khỏe hằng ngày, không cần kiến thức y khoa.

## Chức năng

Toàn bộ bảng dưới là **kế hoạch**, chưa triển khai.

| Mảng             | Người dùng ghi                        | AI hỗ trợ                         |
| ---------------- | ------------------------------------- | --------------------------------- |
| Vận động (chính) | loại hoạt động, thời lượng, ghi chú   | gợi ý hoạt động phù hợp mục tiêu  |
| Ăn uống (chính)  | bữa ăn, calo so với mục tiêu thâm hụt | tổng kết, gợi ý điều chỉnh bữa ăn |
| Giấc ngủ (phụ)   | giờ ngủ, giờ dậy, chất lượng          | gợi ý lịch ngủ đều hơn            |
| Tâm trạng (phụ)  | cảm xúc, thời điểm, ghi chú, thẻ      | gợi ý thói quen tốt cho tinh thần |

Ngoài bốn nhật ký:

- **Mô hình cơ thể:** xem động tác chuyển động và nhóm cơ được tác động (minh họa, không phải tư vấn y khoa).
- **Linh vật:** chiếc lá Nori chuyển động, tạo cảm giác thân thiện.
- **Web (sau):** người dùng xem dữ liệu của mình; quản trị viên quản lý hệ thống.
- **Trang chính:** tóm tắt gần đây và ghi nhanh trong ngày.
- **Lịch sử và xu hướng:** xem theo ngày, tuần bằng biểu đồ đơn giản.
- **Nhắc nhở:** ví dụ hôm nay chưa ghi nhật ký.
- **Tài khoản:** đăng ký, đăng nhập; sửa và xóa dữ liệu của mình.

### Vai trò của AI

AI là lớp hỗ trợ, không phải trung tâm của ứng dụng.

- Chỉ nhận phần dữ liệu tối thiểu, và người dùng được báo dữ liệu nào được gửi đi.
- Gợi ý dựa trên dữ liệu đã nhập; dữ liệu ít thì nói rõ là chưa đủ.
- Ngôn ngữ trung tính, không phán xét, không chẩn đoán.
- Khóa API chỉ nằm ở server.

Chi tiết: [docs/PRODUCT.md](docs/PRODUCT.md).

## Kiến trúc

```mermaid
flowchart LR
  M["Mobile (Flutter)"] -->|HTTP JSON| A["API (Next.js)"]
  W["Web (Next.js, sau)"] -.->|HTTP JSON| A
  A --> D[("PostgreSQL")]
  A -.->|sau| AI["Dịch vụ AI"]
  M --> L[("Lưu trên máy (sau)")]
```

Đường nét đứt và mục ghi "sau" chưa được xây. App gọi API để đăng nhập, ghi và xóa bữa ăn, buổi tập, đặt mục tiêu calo.

- App chỉ nói chuyện với server qua HTTP, không truy cập database.
- Contract dữ liệu giữa client và server khai báo bằng zod ở `packages/shared`.
- Mọi truy cập database đi qua `packages/db`.

## Công nghệ

| Phần             | Công nghệ                               |
| ---------------- | --------------------------------------- |
| Mobile           | Flutter 3.47 (Dart 3.13), Material      |
| API              | Next.js 16 route handlers, TypeScript 6 |
| Web (sau)        | Next.js, TypeScript, GSAP, Three.js     |
| Database         | PostgreSQL 17, Drizzle ORM              |
| Contract         | zod 4                                   |
| Monorepo         | Bun workspaces                          |
| Lint và format   | Biome, `dart format`, `flutter analyze` |
| Hook, commit, CI | lefthook, commitlint, GitHub Actions    |

Đăng nhập dùng Better Auth, database trên Neon. Chưa chốt: nhà cung cấp AI, nơi deploy API (dự kiến Render).

## Cấu trúc thư mục

```text
apps/
  mobile/            Ứng dụng Flutter
    assets/images/   logo
    lib/widgets/     widget dùng chung (linh vật)
    lib/theme/       màu và theme
    lib/l10n/        chuỗi giao diện tiếng Việt
    lib/features/    mỗi tính năng một thư mục
    test/
  api/               Next.js, chỉ có API (cổng 4000)
    src/app/api/     route handlers
  web/               chưa dựng
packages/
  shared/            schema zod dùng chung cho TypeScript
  db/                schema và kết nối Drizzle
docs/                chuẩn kỹ thuật, sản phẩm, bài học
scripts/             verify, kiểm tra ranh giới, hook
.agents/skills/      hướng dẫn theo loại việc cho AI agent
.github/             CI, mẫu PR và issue
```

## Tiến độ

- [x] Monorepo, rule, hook, CI, bảo vệ nhánh `main`
- [x] API kiểm tra tình trạng (`/api/health`, `/api/health/db`)
- [x] App Flutter: màn Hôm nay (ba lá, xem lại ngày cũ), màn Tập (hình cơ 2D), hồ sơ, giao diện sáng / tối / theo hệ thống
- [x] Thư viện bài tập, yêu thích, lịch tập theo thể trạng và môn thích, kế hoạch hôm nay và màn tập (lưu trên máy)
- [x] Gợi ý sau khi ghi giấc ngủ, tâm trạng: lời nhắc, biểu đồ 7 ngày, buổi tập nhẹ hơn sau đêm ngủ ít
- [ ] Giới thiệu lần đầu, thói quen yêu thích
- [x] Linh vật chuyển động (chớp mắt, vẫy tay, nhảy khi chạm)
- [x] Hình cơ 2D vẽ bằng code, nhóm cơ đã tập phát sáng
- [ ] Bốn nhật ký và trang chính
- [x] Tài khoản, database trên Neon, API có kiểm tra quyền sở hữu
- [ ] Sửa bản ghi trên app, đăng nhập Google, quên mật khẩu, xóa tài khoản
- [ ] Lịch sử và xu hướng
- [ ] Gợi ý AI
- [ ] Web và deploy

### Liên hệ khóa Flutter

Đồ án ứng dụng **Lab 9** (Onboarding, Favourites, Cart với `shared_preferences`): giới thiệu lần đầu, thả tim bài tập và thói quen, kế hoạch hôm nay. Tiêu chí đạt ở [docs/LABS.md](docs/LABS.md).

## Cài đặt và chạy

### Yêu cầu

| Công cụ                         | Dùng cho                      |
| ------------------------------- | ----------------------------- |
| Git (kèm Git Bash trên Windows) | hook và script `.sh`          |
| Bun, đúng bản ở `.bun-version`  | API, test, công cụ            |
| Node.js                         | hook của Claude Code, Next.js |
| Flutter 3.47+                   | app                           |
| Android Studio và một máy ảo    | chạy app Android              |
| Tài khoản Neon                  | database PostgreSQL           |
| Docker Desktop (tùy chọn)       | PostgreSQL local              |

Build iOS cần macOS và Xcode.

### Lấy mã nguồn

```bash
git clone https://github.com/DaoDungVan/Nori.git
cd Nori
bun install
```

`bun install` cũng cài hook git.

### API và database

Tạo project trên [Neon](https://neon.com), copy `.env.example` thành `.env` ở thư mục gốc, điền chuỗi kết nối và secret, rồi:

```bash
bun run db:migrate
bun run dev:api
```

| Đường dẫn                             | Kết quả mong đợi                         |
| ------------------------------------- | ---------------------------------------- |
| `http://localhost:4000/api/health`    | `{"status":"ok"}`                        |
| `http://localhost:4000/api/health/db` | `{"status":"ok","database":"connected"}` |

| Biến                                       | Ý nghĩa                                                                            |
| ------------------------------------------ | ---------------------------------------------------------------------------------- |
| `DATABASE_URL`                             | chuỗi kết nối Postgres (Neon)                                                      |
| `BETTER_AUTH_SECRET`                       | khóa ký phiên đăng nhập, từ 32 ký tự                                               |
| `BETTER_AUTH_URL`                          | địa chỉ của API                                                                    |
| `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET` | tùy chọn; để trống thì tắt đăng nhập Google                                        |
| `GEMINI_API_KEY`                           | tùy chọn; để trống thì tắt AI ước lượng bữa ăn. Bản miễn phí: chỉ dùng dữ liệu thử |

File `.env` không bao giờ được commit. Muốn dùng PostgreSQL trên máy thì `docker compose up -d postgres` (cổng **5434**).

| API                                     | Việc                                                          |
| --------------------------------------- | ------------------------------------------------------------- |
| `/api/auth/*`                           | đăng ký, đăng nhập, đăng xuất (Better Auth)                   |
| `/api/meals`, `/api/meals/{id}`         | xem theo khoảng thời gian `from`, `to`; thêm, sửa, xóa bữa ăn |
| `/api/exercises`, `/api/exercises/{id}` | tương tự cho buổi tập                                         |
| `/api/nutrition-goal`                   | xem, đặt, xóa mục tiêu calo mỗi ngày                          |
| `/api/body-profile`                     | xem, đặt, xóa số đo cơ thể; trả kèm ước tính calo             |
| `/api/moods`, `/api/moods/{id}`         | tương tự cho tâm trạng (mức 1–5)                              |
| `/api/sleeps`, `/api/sleeps/{id}`       | tương tự cho giấc ngủ, lọc theo giờ thức dậy                  |

Trừ `/api/auth` và `/api/health`, mọi đường dẫn cần `Authorization: Bearer <token>`; mỗi người chỉ thấy dữ liệu của mình.

### Deploy API lên Vercel

Project Vercel đặt Root Directory là `apps/api`, vùng hàm cùng vùng với database. Biến `DATABASE_URL`, `BETTER_AUTH_SECRET` (riêng cho production) và `BETTER_AUTH_URL` đặt trên Vercel, không đưa vào repo. `.vercelignore` giữ file `.env` không bị tải lên.

```bash
bun run db:migrate          # khi có migration mới
bunx vercel deploy --prod   # chạy ở thư mục gốc, sau khi `bunx vercel link`
```

Chỉ deploy khi chủ repo đồng ý.

### Bản iPhone qua Codemagic và TestFlight

Không cần máy Mac. `codemagic.yaml` ở thư mục gốc build file iOS và tải lên TestFlight, chạy bằng tay trong Codemagic. Người thử nội bộ dùng được ngay; người thử bên ngoài phải chờ Apple duyệt (Beta App Review).

- Trong Codemagic: thêm key App Store Connect ở Developer Portal với tên `Nori`; tạo nhóm biến `nori_ios` gồm `CERTIFICATE_PRIVATE_KEY` và `API_URL`, đánh dấu cả hai là bí mật.
- Trong App Store Connect: tạo app với Bundle ID `com.daodungvan.nori`.
- Không đưa file `.p8`, khóa chứng chỉ hay địa chỉ server vào repo.

Bước **Publishing** phải báo đã tải file `.ipa` lên; build xanh mà ghi `No artifacts were found` thì chưa có gì trên TestFlight.

### App

Chạy `flutter doctor` một lần để kiểm tra máy. Sau đó, từ thư mục gốc, mỗi phần chạy ở một terminal:

| Lệnh                     | Chạy gì                                    |
| ------------------------ | ------------------------------------------ |
| `bun run dev:api`        | server (cần để đăng nhập được)             |
| `bun run dev:app`        | app trên máy ảo hoặc điện thoại Android    |
| `bun run dev:app:chrome` | xem thử app trong Chrome, không cần máy ảo |

`dev:app`: mở máy ảo hoặc cắm điện thoại trước. Máy ảo Android mặc định gọi `http://10.0.2.2:4000`; điện thoại thật cần `bun run dev:app --dart-define=API_URL=http://<IP máy tính>:4000`.

`dev:app:chrome`: đặt `WEB_ORIGINS=http://localhost:5000` trong `.env` rồi mới chạy `dev:api`. Đây vẫn là app, **không phải web**. Thêm `--release` khi muốn xem độ mượt thật (không có hot reload).

Web (`apps/web`) chưa dựng nên chưa có lệnh `dev:web`.

## Kiểm tra chất lượng

```bash
bun run verify
```

Gồm lint, kiểm tra ranh giới import, typecheck, test TypeScript, build API, format và phân tích Dart, test Flutter. CI chạy lại các bước này trên mỗi PR.

| Lệnh               | Việc làm                       |
| ------------------ | ------------------------------ |
| `bun run lint:fix` | tự sửa format TS/JS            |
| `bun run boundary` | kiểm tra ranh giới import      |
| `bun run test`     | test TypeScript                |
| `flutter test`     | test app (trong `apps/mobile`) |
| `bun run build`    | build API                      |

Hai rule của app được kiểm tra tự động: màu chỉ khai báo trong `lib/theme/`, và chỉ file `*_storage.dart` được dùng `shared_preferences`.

## Quy trình làm việc

1. Cập nhật `main`, tạo nhánh `type/mô-tả-ngắn`.
2. Làm trong phạm vi đã thống nhất, chạy `bun run verify`.
3. Commit theo Conventional Commits.
4. Push nhánh, mở PR vào `main`.
5. CI xanh thì squash merge, rồi xóa nhánh.

`main` được bảo vệ: không push thẳng, không force push.

| Tài liệu                                   | Nội dung                    |
| ------------------------------------------ | --------------------------- |
| [AGENTS.md](AGENTS.md)                     | quy tắc cho AI agent        |
| [CONTRIBUTING.md](CONTRIBUTING.md)         | branch, commit, PR, hook    |
| [docs/ENGINEERING.md](docs/ENGINEERING.md) | chuẩn code và quality gates |
| [docs/PRODUCT.md](docs/PRODUCT.md)         | phạm vi sản phẩm            |
| [docs/LABS.md](docs/LABS.md)               | liên hệ khóa Flutter        |

## Xử lý sự cố

| Hiện tượng                             | Cách xử lý                                                           |
| -------------------------------------- | -------------------------------------------------------------------- |
| `/api/health/db` trả 503               | kiểm tra `DATABASE_URL` trong `.env`, rồi chạy lại `bun run dev:api` |
| Hook không chạy khi commit             | `bun run prepare`                                                    |
| `verify` báo Flutter UNVERIFIED        | thêm Flutter vào `PATH`                                              |
| `flutter` lỗi broken pipe trên Windows | không nối output vào `head`; ghi ra file rồi đọc                     |
| Cổng 4000 hoặc 5434 đã bị chiếm        | tắt tiến trình hoặc container đang dùng cổng đó                      |
