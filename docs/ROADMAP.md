# Lộ trình

## Trạng thái

Cập nhật 2026-12-24.

- **Giai đoạn 0 (chuẩn bị cho agent): xong, đã duyệt 2026-12-22.** Đã cài 12 skill ngoài, viết 4 skill riêng, `CLAUDE.md` và `docs/`.
- Git: giai đoạn 0 đã commit trên nhánh `main`; remote `origin` trỏ tới `https://github.com/QH27/flutter-kit.git`.
- Tiến độ từng mục: `PROGRESS.md` ở gốc repo.
- Flutter 3.50.4 (Dart 3.14.4) đã cài ngày 2026-12-23 ở `%USERPROFILE%\develop\flutter`. Pub cache và Android SDK cũng đặt trong `%USERPROFILE%\develop\`, qua biến `PUB_CACHE` và `ANDROID_HOME`: app Claude có vùng AppData riêng, công cụ khác không thấy file agent tạo ở đó.
- App chạy thử trên máy ảo `flutter_kit_medium` (người dùng yêu cầu ngày 2026-12-24, thay cho quyết định không dùng emulator ngày 2026-12-23) hoặc điện thoại Android thật. Đo animation ở profile mode chỉ làm được trên điện thoại thật.
- Dart MCP server khai báo trong `.mcp.json`. Người dùng yêu cầu agent tạo file này ngày 2026-12-24, thay cho việc tự chạy `claude mcp add`, vì máy không có lệnh `claude`.
- Không tự sang giai đoạn tiếp theo khi chưa được duyệt.

Mỗi giai đoạn chỉ xong khi đạt **mọi** điều kiện ở mục "Xong khi" và đạt điều kiện "xong" chung trong `CLAUDE.md`.

## Giai đoạn 1. Khởi tạo

Việc cần làm:

1. Cài Flutter bản stable 3.50 mới nhất, tối thiểu 3.50.2, rồi chạy `flutter --version`, `dart --version`, `flutter doctor -v`. Đã làm 2026-12-23: Flutter 3.50.4, agent cài theo yêu cầu của người dùng, chi tiết ở `PROGRESS.md` mục 1.1. Nâng cấp thì vẫn hỏi trước.
2. Thêm Dart MCP server vào `.mcp.json` ở gốc repo, gọi qua `cmd /c dart mcp-server`. Đã làm 2026-12-24, chi tiết ở `PROGRESS.md` mục E8. Trên Windows `dart` là file `.bat`, nên gọi thẳng `dart` không qua shell thì lỗi `ENOENT`. Mở repo trên macOS thì đổi thành lệnh `dart` với tham số `mcp-server`. Kiểm bằng danh sách MCP server của một phiên Claude Code mới mở trong repo.
3. Trước khi tạo project, `git status` phải sạch: giai đoạn 0 đã có commit.
4. Đọc `flutter create --help`, rồi chạy `flutter create --template=package --project-name flutter_kit .` (chưa kiểm chứng).
5. Chạy `flutter create --org com.example --platforms android,ios example` ở thư mục gốc (chưa kiểm chứng). Mặc định Flutter tạo cả thư mục `windows/`; khi đó plugin cần symlink và Flutter yêu cầu bật Developer Mode của Windows. Sau này cần web hay desktop thì chạy `flutter create --platforms web .` trong `example/`. Trong `example/pubspec.yaml` thêm `flutter_kit` dạng path dependency trỏ về `../`.
6. Chạy `git status` và `git diff -- CLAUDE.md docs .claude/skills`. File nào trong `CLAUDE.md`, `docs/`, `.claude/skills/` bị đổi hay bị xóa thì dừng và báo lại.
7. Chuyển import cũ ở gốc và `example/` bằng `dart fix --apply --code=migrate_design_widgets`. Lệnh báo thiếu package thì chạy `flutter pub add material_ui cupertino_ui` rồi chạy lại.
8. Thêm package theo bảng ở mục 10 của `docs/ARCHITECTURE.md`:
   - Gốc: `material_ui`, `cupertino_ui`, `motor` (khóa `^2.0.0`).
   - `example/`: `flutter_riverpod`, `go_router`, `dio`, `flutter_secure_storage`, `freezed_annotation`, `json_annotation`; dev: `build_runner`, `freezed`, `json_serializable`.
   - Trước mỗi package, kiểm lại ngày phát hành, hỗ trợ Flutter 3.50 và `material_ui`. Bản trên pub.dev mới hơn bảng thì cập nhật bảng.
9. Kiểm `motor` 2.0.0 không import `package:flutter/material.dart` hay `package:flutter/cupertino.dart`: đọc mã nguồn trên GitHub, hoặc trong pub cache (ngoài thư mục repo, phải hỏi trước). Đã làm 2026-12-22: không file nào import, chi tiết ở `PROGRESS.md` mục 1.9.
10. `analysis_options.yaml` ở gốc và `example/`: bật `strict-casts`, `strict-inference`, `strict-raw-types`; loại `**/*.g.dart` và `**/*.freezed.dart`.
11. Android trong `example/`: `minSdk` tối thiểu 24, theo yêu cầu của `flutter_secure_storage` 11.
12. Chạy `dart run skills@ get` để xem package nào có kèm skill chính thức (chưa kiểm chứng). Đọc phần trợ giúp của lệnh trước để chắc nó hỏi chọn chứ không tự cài; pub.dev còn ghi lệnh `dart run skills@ list`. Hỏi trước khi chọn cài skill nào.

Xong khi:

- `flutter --version` báo 3.50.2 trở lên và Dart 3.14.x.
- `.mcp.json` có mục `dart`, và một phiên Claude Code mới mở trong repo báo server `dart` kết nối được.
- `cd example; flutter run` mở được app trên điện thoại Android.
- `flutter analyze` và `flutter test` sạch ở gốc và trong `example/`.
- Tìm chuỗi `package:flutter/material.dart` và `package:flutter/cupertino.dart` trong `lib/`, `test/`, `example/lib/`, `example/test/` không còn kết quả.
- `CLAUDE.md`, `docs/`, `.claude/skills/` giống hệt bước 3, trừ bảng package đã cập nhật.
- Bảng package trong `docs/ARCHITECTURE.md` khớp phiên bản trong `pubspec.lock` của gốc và `example/`.

## Giai đoạn 2. Nền

Việc cần làm:

1. Theme sáng và tối, token trong `lib/src/theme/` theo mục 6 của `docs/ARCHITECTURE.md`.
2. Khung gallery trong `example/lib/gallery/`: trang danh sách và khung chung có công tắc sáng/tối, cỡ chữ (1.0, 1.5, 2.0) và giảm chuyển động.
3. Đa ngôn ngữ trong `example/lib/core/l10n/`: tiếng Việt làm template, thêm tiếng Anh.
4. `example/lib/core/`: env, dio client, `ApiException`, `AuthInterceptor`, `TokenStorage`, router có route guard. `ProviderScope` tắt retry.
5. Feature `auth` theo skill `add-feature`: đăng ký, đăng nhập, đăng xuất, đăng xuất mọi thiết bị, lấy `me`, splash khôi phục phiên. Contract chưa liệt kê field của `user`, nên lấy đúng field từ `nest-kit`.
6. Điện thoại nối USB gọi `nest-kit` trên máy qua `adb reverse tcp:<cổng> tcp:<cổng>`, rồi dùng địa chỉ `http://localhost:<cổng>`. Lệnh `adb` nằm trong `%ANDROID_HOME%\platform-tools`. Bản debug cần cho phép HTTP thường (chưa kiểm chứng).

Xong khi:

- Với `nest-kit` chạy ở máy: đăng ký, đăng nhập, đóng rồi mở lại app vẫn còn phiên, đăng xuất. Làm tay trên điện thoại Android và đúng cả bốn bước.
- Test `AuthInterceptor` với `HttpClientAdapter` giả:
  - 5 request cùng nhận 401 `invalid_token` thì `/auth/refresh` được gọi đúng 1 lần, cả 5 request được gửi lại và thành công.
  - Refresh nhận `refresh_token_reused` thì token bị xóa và trạng thái là chưa đăng nhập.
  - 401 `invalid_credentials` không gọi refresh.
- Test router: chưa đăng nhập mà mở route cần đăng nhập thì bị chuyển về màn hình đăng nhập.
- Test token theme: getter ném `StateError` khi thiếu extension; getter thời lượng trả `Duration.zero` khi bật giảm chuyển động.
- Gallery chuyển được sáng/tối, cỡ chữ và giảm chuyển động.

## Giai đoạn 3. Form và list

Việc cần làm:

1. Mọi mục nhóm Input trong `docs/SCOPE.md`, trừ "Chọn và crop ảnh" vì cần package ngoài stack.
2. Infinite scroll và Pull-to-refresh trong nhóm List.
3. Bottom sheet trong nhóm Phản hồi.
4. Paging trong nhóm Logic, kèm một màn hình demo dùng `KitPagedList`.

Xong khi:

- Các mục trên đã tick trong `docs/SCOPE.md`, mỗi mục đạt điều kiện "xong" của skill `add-widget` hoặc `add-feature`.
- Test infinite list: cuộn tới cuối gọi `onLoadMore` đúng 1 lần dù đang tải; trang sau lỗi thì hiện lỗi ở cuối danh sách; `nextCursor` là `null` thì không gọi thêm.
- Test tiền VND và số điện thoại VN: nhập, dán và xóa cho ra đúng giá trị.

## Giai đoạn 4. Animation

Việc cần làm:

1. Làm trước `KitPressable` và `KitSpringSheet` bằng `motor`, chạy `cd example; flutter run --profile` trên điện thoại Android để xác nhận `motor` 2.0.0 chạy được với Flutter 3.50. Profile mode không chạy trên emulator. Lỗi thì dừng và báo theo skill `debug-with-evidence`, chưa làm tiếp.
2. Các mục còn lại của nhóm Animation trong `docs/SCOPE.md`, theo skill `add-animation`.
3. Skeleton trong nhóm Phản hồi, dùng `KitShimmer`.

Xong khi:

- Các mục trên đã tick trong `docs/SCOPE.md`.
- Mỗi demo trong gallery có nút chạy lại.
- Ở profile mode trên điện thoại Android, DevTools Performance không có frame nào vượt 16 ms khi chạy từng demo.
- Bật "Remove animations" trong cài đặt Android, hoặc công tắc giảm chuyển động của gallery: mỗi animation làm đúng như dartdoc ghi, và có test cho trạng thái này.

## Giai đoạn 5. Phần còn lại của SCOPE

Việc cần làm: các mục chưa tick trong `docs/SCOPE.md`, chỉ thêm khi có app thật cần tới. Mục cần package ngoài stack thì hỏi trước khi thêm.

Xong khi, với từng mục: đạt điều kiện "xong" trong `CLAUDE.md`, và cột ghi chú của mục đó trong `docs/SCOPE.md` có tên app cần nó.

## Ngoài phạm vi

CI/CD, phát hành lên store, build iOS ở máy này, desktop.
