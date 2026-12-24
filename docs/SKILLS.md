# Skill trong repo

Cập nhật 2026-12-22. Skill là tài liệu tham khảo. Chỗ nào skill trái với `CLAUDE.md` hoặc `docs/ARCHITECTURE.md` thì theo repo, xem bảng xung đột ở mục 2.

## 1. Skill cài ngoài

Cài bằng lệnh:

```
npx -y skills@1.12.2 add flutter/agent-plugins --skill flutter-add-widget-preview flutter-add-widget-test flutter-add-integration-test flutter-build-responsive-layout flutter-fix-layout-issues flutter-setup-declarative-routing flutter-setup-localization dart-add-unit-test dart-run-static-analysis dart-fix-runtime-errors dart-resolve-package-conflicts dart-use-pattern-matching -a claude-code -y
```

Kiểm bằng `npx -y skills@1.12.2 list`. Nguồn là GitHub `flutter/agent-plugins`. Repo nguồn có 25 skill: 12 skill dưới đây được cài, 3 skill cố ý không cài (mục 3), 10 skill còn lại chưa đánh giá. Commit lấy từ `skills-lock.json`.

| Skill | Nguồn | Commit | Dùng khi nào |
|---|---|---|---|
| `flutter-add-widget-preview` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Viết `@Preview` cho widget trong `lib/src/widgets/` và `lib/src/motion/`. Đây là một bước của skill `add-widget`. |
| `flutter-add-widget-test` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Viết widget test bằng `WidgetTester` cho widget trong `lib/` và màn hình trong `example/`. |
| `flutter-add-integration-test` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Viết test luồng đầu cuối trong `example/integration_test/`, ví dụ đăng nhập rồi đăng xuất. |
| `flutter-build-responsive-layout` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Layout phải đổi theo bề rộng cửa sổ: khung gallery, màn hình trong `example/`. |
| `flutter-fix-layout-issues` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Gặp "RenderFlex overflowed", "unbounded height/width", "Incorrect use of ParentData widget". Thu bằng chứng theo `debug-with-evidence` trước. |
| `flutter-setup-declarative-routing` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Dựng `go_router` trong `example/lib/core/router/`: route guard, nested nav, deep link Android. |
| `flutter-setup-localization` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Bật đa ngôn ngữ cho `example/`, ARB đặt ở `example/lib/core/l10n/`. |
| `dart-add-unit-test` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Test hàm trong `lib/src/utils/`, repository và Notifier trong `example/`. |
| `dart-run-static-analysis` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Cấu hình `analysis_options.yaml`, chạy `flutter analyze` và `dart fix`. |
| `dart-fix-runtime-errors` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | Sửa lỗi type và null safety mà analyzer báo. Tên skill nói "runtime" nhưng nội dung là lỗi phân tích tĩnh. |
| `dart-resolve-package-conflicts` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | `flutter pub get` lỗi vì xung đột phiên bản, hoặc cần nâng cấp package. |
| `dart-use-pattern-matching` | `flutter/agent-plugins` | `4525385100af3536abbe04230bcf2fea265ae56d` | `switch` trên sealed class, union của `freezed` hoặc `AsyncValue`; tách path segment; record. Không dùng để parse model API. |

Lưu ý chung:

- Frontmatter của cả 12 skill ghi `model: models/gemini-3.1-pro-preview`, tức nội dung do AI sinh. Ví dụ code trong skill chưa được kiểm trên repo này.
- Nhiều skill nhắc tới công cụ của Dart MCP server, khai báo trong `.mcp.json`. Theo bản 1.2.2, kiểm ngày 2026-12-24:
  - Có sẵn đúng tên: `analyze_files`, `get_runtime_errors`, `hot_reload`.
  - Đã gộp: `get_widget_tree` là lệnh con của `widget_inspector`, `tap` là lệnh con của `flutter_driver_command`.
  - Không bật sẵn: `launch_app`, `dart_fix`, `dart_format`. Dùng `flutter run`, `dart fix`, `dart format`.
  - Phiên nào không kết nối được server thì dùng lệnh CLI: `flutter analyze`, `flutter run`, `flutter test`.
- Skill `dart-use-pattern-matching` kèm file `examples/json_patterns.dart`. Đó là ví dụ của skill, không phải code của repo.

## 2. Xung đột giữa skill và repo

| Skill | Skill khuyên | Repo theo | Cách làm ở repo |
|---|---|---|---|
| `flutter-setup-localization` | Lấy delegate Material và Cupertino từ `material_ui`/`cupertino_ui`, không lấy từ `flutter_localizations`. | Skill. Không xung đột, nhưng khác nhiều tutorial cũ. | `localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates]`, trong đó `GlobalMaterialLocalizations` import từ `package:material_ui/material_ui.dart`. Không import `flutter_localizations`. Không dùng `AppLocalizations.localizationsDelegates`: Flutter 3.50.0 và 3.50.1 sinh danh sách này từ `flutter_localizations` (issue 191072, sửa ở 3.50.2). |
| `flutter-setup-localization` | Gọi `AppLocalizations.of(context)!`. | Repo: cấm `!`. | Đặt `nullable-getter: false` trong `example/l10n.yaml`, khi đó `AppLocalizations.of(context)` trả kiểu không null. |
| `flutter-setup-localization` | ARB ở `lib/l10n`, locale `en` và `es`. | Repo. | Đa ngôn ngữ là logic mẫu nên chỉ có trong `example/`: `arb-dir: lib/core/l10n`, template `app_vi.arb`, thêm `app_en.arb`. Widget trong `lib/` không có chuỗi hiển thị cố định mà nhận chuỗi qua tham số. |
| `flutter-setup-declarative-routing` | Dùng tham số `redirect` của `GoRouter`; router là biến toàn cục. | Skill về `redirect`, repo về chỗ đặt router. | `redirect` đọc trạng thái đăng nhập từ Riverpod. `GoRouter` tạo trong một provider ở `example/lib/core/router/app_router.dart`. Provider này dùng `ref.listen` trên auth để báo cho `refreshListenable`, còn `redirect` đọc bằng `ref.read`. Không `ref.watch` auth trong provider router, vì làm vậy tạo lại `GoRouter` và mất stack điều hướng. |
| `flutter-setup-declarative-routing` | `state.pathParameters['id']!`. | Repo: cấm `!`. | Tách bằng map pattern: `final {'id': id} = state.pathParameters;`. Thiếu key thì ném `StateError` (dart.dev, pattern types). |
| `flutter-setup-declarative-routing` | `usePathUrlStrategy()` cho web; deep link iOS qua `xcrun simctl`. | Repo. | Repo không nhắm web nên bỏ `usePathUrlStrategy`. Deep link chỉ kiểm được trên Android, bằng lệnh `adb shell am start` như skill hướng dẫn; phần iOS luôn ghi là chưa kiểm chứng. |
| `flutter-add-integration-test` | Chạy trên Chrome, `web-server`, Firebase Test Lab; khám phá app bằng công cụ MCP. | Repo. | Ở máy này chỉ kiểm được trên Android emulator hoặc máy Android thật: `cd example; flutter test integration_test`. Firebase Test Lab thuộc CI/CD, ngoài phạm vi. Chỉ khám phá bằng MCP khi đã thêm MCP `dart`. `enableFlutterDriverExtension()` chỉ đặt trong entry point riêng cho test, không đặt trong `example/lib/main.dart`. |
| `flutter-add-widget-preview` | Preview tự dựng theme bằng `ColorScheme.fromSeed(seedColor: Colors.teal)`; ví dụ dùng `preview.brightness!`. | Repo. | Preview bọc bằng theme của `lib/src/theme/` qua một lớp `Preview` tùy biến dùng chung, có bản sáng và tối. Không tạo theme riêng, không dùng `!`. Preview đặt ở file `<tên>_preview.dart` cạnh widget và không export. Previewer chạy trên web nên widget trong `lib/` không được dùng `dart:io` hay plugin native, khớp với quy tắc `lib/` chỉ chứa UI. |
| `flutter-add-widget-test` | Bọc widget trong `MaterialApp` trần nếu cần theme. | Repo. | Bọc bằng `MaterialApp(theme: KitTheme.light())` hoặc `KitTheme.dark()`. `MaterialApp` trần không có token của repo, nên widget sẽ ném `StateError` khi đọc token. |
| `flutter-build-responsive-layout` | Ví dụ viết cứng `600`, `maxWidth: 800`, `SizedBox(width: 250)`, `Colors.blue`. | Repo. | Breakpoint, độ rộng tối đa và màu lấy từ token trong `lib/src/theme/`. Không viết số cứng trong widget. |
| `dart-add-unit-test` | Dùng `package:test`; mock bằng `mockito` và `build_runner`. | Repo. | Dùng `flutter_test` theo stack. Thay mock bằng repository giả viết tay (`class FakeAuthRepository implements AuthRepository`) và override provider bằng `overrideWithValue`. Không thêm `mockito` hay `mocktail`. Riverpod cũng khuyên giả repository, không giả Notifier. |
| `dart-run-static-analysis` | Hướng dẫn dập diagnostic bằng `// ignore:` và `// ignore_for_file:`. | Repo: cấm `// ignore:`. | Không dùng `// ignore:` trong code viết tay. Chỉ loại file sinh ra (`**/*.g.dart`, `**/*.freezed.dart`) bằng `analyzer: exclude:`. Bật `strict-casts`, `strict-inference`, `strict-raw-types` như skill khuyên. |
| `dart-fix-runtime-errors` | Dùng `!` cho null assertion, `late` khi "chắc chắn đã khởi tạo", `??` làm giá trị dự phòng. | Repo. | Không dùng `!`. Chỉ dùng `??` khi `null` có nghĩa nghiệp vụ, không dùng để che lỗi. Chỉ dùng `late` cho field gán trong `initState`, ví dụ controller animation. Bug lúc chạy thì làm theo `debug-with-evidence` trước; skill này chỉ để tham khảo khi sửa lỗi type. Dự án Flutter chạy `flutter test`, không chạy `dart test`. |
| `dart-use-pattern-matching` | Tự parse JSON bằng map pattern vào sealed class; dùng null-assert pattern `:field!`. | Repo. | Model API dùng `freezed` và `json_serializable` (`fromJson`), không parse tay. Pattern dùng để `switch` trên state và union. Dùng null-check pattern `?` thay cho null-assert `!`. `Map<String, dynamic>` chỉ xuất hiện ở chữ ký `fromJson`/`toJson` mà `json_serializable` yêu cầu. |
| `dart-resolve-package-conflicts` | `dart pub get --enforce-lockfile` trong CI; lệnh `dart pub`. | Repo. | CI ngoài phạm vi. Repo dùng `flutter pub` cho cả gốc và `example/`. Trước khi nâng major phải kiểm lại theo cột "hỗ trợ" trong bảng package ở `docs/ARCHITECTURE.md`. |

## 3. Skill cố ý không cài

| Skill hoặc plugin | Lý do |
|---|---|
| `flutter-apply-architecture-best-practices` | Dạy ViewModel bằng `ChangeNotifier` và DI bằng `provider`, trái với Riverpod. |
| `flutter-use-http-package` | Dạy gói `http`, trái với `dio`. |
| `flutter-implement-json-serialization` | Dạy viết tay `fromJson`/`toJson`, trái với `freezed`. |
| Plugin `dart-and-flutter` cho Claude Code | Cài kèm cả ba skill trên. Vì vậy repo cài skill lẻ và thêm Dart MCP server riêng. |

## 4. Skill riêng của repo

Nằm trong `.claude/skills/`, viết theo `docs/ARCHITECTURE.md`.

| Skill | Dùng khi nào |
|---|---|
| `add-widget` | Thêm hoặc sửa một widget trong `lib/src/widgets/`. |
| `add-animation` | Thêm chuyển động hoặc widget trong `lib/src/motion/`. |
| `add-feature` | Thêm logic mẫu trong `example/lib/features/`. |
| `debug-with-evidence` | Có bug, test đỏ, lỗi build hoặc hành vi khác mong đợi. |

Skill mới chưa hiện trong phiên thì gõ `/reload-skills`.
