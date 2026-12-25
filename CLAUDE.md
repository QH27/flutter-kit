# flutter-kit

Kho mẫu cá nhân cho app Flutter: widget, animation và helper nằm trong `lib/` để app khác dùng qua git dependency, còn logic mẫu nằm trong `example/` để mở ra copy.
App `example/` vừa là gallery xem thử từng widget, vừa là app mẫu chạy với backend `nest-kit` theo `docs/API_CONTRACT.md`.

## Stack

| Phần | Chọn |
|---|---|
| Framework | Flutter 3.50.x (tối thiểu 3.50.2), Dart 3.14.x |
| UI nền | `material_ui` 1.x và `cupertino_ui` 1.x |
| State và DI | Riverpod 3 (`flutter_riverpod`), provider viết tay |
| Điều hướng | `go_router` 18 |
| Model | `freezed` 4 + `json_serializable` 6 |
| HTTP | `dio` 5 |
| Animation | Implicit animation của Flutter, `motor` 2 cho spring |
| Lưu token | `flutter_secure_storage` 11 |
| Test | `flutter_test`, Widget Preview |

- `lib/` chỉ phụ thuộc `material_ui`, `cupertino_ui`, `motor`. Riverpod, `go_router`, `freezed`, `dio`, `flutter_secure_storage` chỉ dùng trong `example/`.
- Bản cụ thể, ngày kiểm và mức hỗ trợ Flutter 3.50: mục 10 của `docs/ARCHITECTURE.md`.
- Không đổi stack. Thấy lý do mạnh để đổi thì hỏi.
- **Máy này là Windows nên chỉ chạy được Android.** Phần iOS (build, chạy, deep link, Keychain) luôn đánh dấu *chưa kiểm chứng*.

## Bản đồ tài liệu

| File | Đọc khi |
|---|---|
| `PROGRESS.md` | Đầu mỗi phiên, cùng `git diff`: mục nào DONE, BLOCKED, đang làm |
| `docs/MILESTONES.md` | Trước mỗi milestone tự động hoặc thủ công: thứ tự M0–M9, cổng test và model tier |
| `docs/ROADMAP.md` | Trước khi làm một giai đoạn: việc cần làm và điều kiện xong |
| `docs/SCOPE.md` | Trước khi làm một mục; tick sau khi xong |
| `docs/ARCHITECTURE.md` | Trước khi tạo file hay thêm package: thư mục, chiều phụ thuộc, theme, API client, animation, bảng quyết định |
| `docs/API_CONTRACT.md` | Trước khi viết model, repository, interceptor. Không sửa ở repo này; muốn đổi thì sửa ở `nest-kit` |
| `docs/SKILLS.md` | Trước khi dùng skill cài ngoài: skill nào khuyên trái với repo và repo theo bên nào |

Skill riêng trong `.claude/skills/`: `add-widget`, `add-animation`, `add-feature`, `debug-with-evidence`. File `.agents/skills.json` trỏ Antigravity vào `.claude/skills/` để dùng chung không trùng lặp.

## Lệnh thường dùng

Các lệnh từ `flutter pub get` tới `flutter run` đã chạy được ngày 2026-12-24. Ba lệnh cuối (chưa kiểm chứng). Máy ảo Android tên `flutter_kit_medium`, cách mở ở `PROGRESS.md` mục E9.

```
flutter pub get                               # ở gốc, lặp lại trong example/
dart format --set-exit-if-changed .           # kiểm format
flutter analyze
flutter test                                  # test của lib/
cd example; flutter test                      # test của example/
cd example; dart run build_runner build       # sinh code freezed và json_serializable
cd example; flutter run                       # chạy gallery trên điện thoại hoặc máy ảo Android
cd example; flutter run --profile             # đo animation, chỉ trên điện thoại thật
cd example; flutter test integration_test     # cần điện thoại hoặc máy ảo Android đang mở
flutter widget-preview start                  # Widget Preview, mở trên Chrome
```

Đã chạy được: `npx -y skills@1.12.2 list` để liệt kê skill cài ngoài.

Dart MCP server khai báo trong `.mcp.json`. Skill nào nhắc công cụ MCP không có trong phiên thì xem tên thay thế ở mục 1 của `docs/SKILLS.md`, hoặc dùng lệnh CLI tương ứng ở trên.

## Cấu trúc và đặt tên

```
lib/flutter_kit.dart             export công khai, không export file *_preview.dart
lib/src/theme/                   token: màu, chữ, khoảng cách, bo góc, thời lượng, spring, breakpoint
lib/src/widgets/<nhóm>/          input, display, feedback, list, navigation
lib/src/motion/                  widget animation
lib/src/utils/                   extension và helper thuần
test/src/                        test của lib/, cùng cấu trúc với lib/src/
example/lib/gallery/<nhóm>/      mỗi widget một trang xem thử
example/lib/core/                env, api (dio), storage, router, l10n
example/lib/features/<feature>/  data / application / presentation
example/test/                    test của example/, cùng cấu trúc với example/lib/
```

- File `snake_case`, mỗi file một widget công khai, tên file theo tên class: `KitButton` nằm ở `kit_button.dart`.
- Class và widget công khai trong `lib/` có tiền tố `Kit`.
- Preview của `kit_x.dart` nằm ở `kit_x_preview.dart` cùng thư mục.
- Trang gallery: `example/lib/gallery/<nhóm>/kit_x_page.dart`.
- Test: `<tên file>_test.dart`, cùng đường dẫn tương đối với file được test.
- Extension: file `<kiểu>_x.dart`, ví dụ `date_time_x.dart` chứa `extension KitDateTimeX on DateTime`.
- Feature: `data/<feature>_repository.dart`, `data/models/`, `application/<feature>_notifier.dart`, `presentation/<tên>_screen.dart`. Provider đặt tên `<tên>Provider`.

## Quy tắc riêng của repo

- Không import `package:flutter/material.dart` hay `package:flutter/cupertino.dart`. Dùng `package:material_ui/material_ui.dart` và `package:cupertino_ui/cupertino_ui.dart`.
- Trước khi thêm package: kiểm tra ngày phát hành gần nhất, hỗ trợ Flutter 3.50 và `material_ui`. Không thêm package còn import `package:flutter/material.dart`. Ghi kết quả vào bảng package trong `docs/ARCHITECTURE.md`.
- Màu, chữ, khoảng cách và thời lượng lấy từ theme, không viết số cứng trong widget.
- Animation kiểm tra cài đặt giảm chuyển động của máy (`context.reduceMotion`).
- Widget trong `lib/` có `const` constructor khi có thể và có dartdoc ngắn.
- `lib/` không import Riverpod, `dio`, `go_router`, `freezed` hay plugin native. Widget trong `lib/` nhận chuỗi hiển thị qua tham số.
- Feature không import feature khác. Widget không gọi repository trực tiếp.

## Quy tắc làm việc

- Chọn cách đơn giản nhất giải quyết trọn vấn đề. Không thêm lớp trừu tượng, helper hay thư viện khi chưa thật sự cần.
- Mỗi việc có một cách làm. Tìm pattern có sẵn trong repo trước khi viết mới.
- Không thêm fallback, retry, nhánh tương thích ngược hay giá trị mặc định chỉ để che lỗi.
- Tiền đề sai thì báo lỗi rõ ràng ngay. Không bắt lỗi rồi trả về `null` hay danh sách rỗng.
- Validate ở ranh giới: input người dùng, API, biến môi trường, dịch vụ ngoài. Bên trong thì tin vào type.
- Không dùng `dynamic`, toán tử `!` hay `// ignore:` để dập lỗi analyzer. Sửa quan hệ type.
- Sửa ít nhất có thể. Không refactor, đổi tên hay format lại phần không liên quan. Thấy lỗi khác thì báo, không tự sửa.
- Chưa có bằng chứng thì chưa sửa bug. Dùng skill `debug-with-evidence`.
- Không chắc về API của thư viện thì đọc tài liệu đúng phiên bản đang cài, không viết theo trí nhớ.
- Đánh giá độ phức tạp của task để chọn model tier (`flash_lite`/`flash`/`pro`) và effort phù hợp theo `.agents/rules/model-effort-routing.md`.

## Thế nào là xong một việc

- `dart format --set-exit-if-changed .` không đổi file nào, `flutter analyze` không còn issue, ở gốc và trong `example/`.
- `flutter test` qua, ở gốc và trong `example/`.
- Có trang gallery đủ trạng thái: mặc định, disabled, loading, lỗi, rỗng nếu áp dụng.
- Đã tick mục tương ứng trong `docs/SCOPE.md`.
- Phần chưa kiểm được, như iOS, ghi rõ là chưa kiểm chứng trong báo cáo.
