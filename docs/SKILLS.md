# Skill trong repo

Cập nhật 2026-12-25. Skill là tài liệu tham khảo. Chỗ nào skill trái với `CLAUDE.md` hoặc `docs/ARCHITECTURE.md` thì theo repo, xem bảng xung đột ở mục 2.

Toàn bộ skill cài đặt nằm tại `.claude/skills/` (dùng `--copy` để tránh lỗi symlink trên Windows) và được theo dõi trong `skills-lock.json`. File `.agents/skills.json` trỏ Antigravity vào `.claude/skills/` để cả Claude Code và Antigravity dùng chung một bộ skill duy nhất.

## 1. Skill cài ngoài

Kiểm bằng `npx -y skills@1.12.2 list`. Commit lấy từ `skills-lock.json`.

### 1.1. Flutter & Dart (`flutter/agent-plugins`)

Cài bằng lệnh:

```
npx -y skills@1.12.2 add flutter/agent-plugins --skill flutter-add-widget-preview flutter-add-widget-test flutter-add-integration-test flutter-build-responsive-layout flutter-fix-layout-issues flutter-setup-declarative-routing flutter-setup-localization dart-add-unit-test dart-run-static-analysis dart-fix-runtime-errors dart-resolve-package-conflicts dart-use-pattern-matching -a claude-code --copy -y
```

Repo nguồn có 25 skill: 12 skill dưới đây được cài, 3 skill cố ý không cài (mục 3), 10 skill còn lại chưa đánh giá.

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

### 1.2. Tối ưu agent, UI/UX và quy trình kỹ thuật

Cài chọn lọc 32 skill không trùng tên, không trùng vai trò từ 5 bộ:

```
npx -y skills@1.12.2 add DietrichGebert/ponytail --skill ponytail ponytail-review ponytail-audit ponytail-debt -a claude-code --copy -y
npx -y skills@1.12.2 add nextlevelbuilder/ui-ux-pro-max-skill --skill ui-ux-pro-max design-system -a claude-code --copy -y
npx -y skills@1.12.2 add https://github.com/Graphify-Labs/graphify/tree/v8/skills/graphify -a claude-code --copy -y
npx -y skills@1.12.2 add obra/superpowers --skill using-superpowers brainstorming writing-plans executing-plans test-driven-development verification-before-completion requesting-code-review receiving-code-review dispatching-parallel-agents subagent-driven-development finishing-a-development-branch writing-skills -a claude-code --copy -y
npx -y skills@1.12.2 add addyosmani/agent-skills --skill spec-driven-development constraint-driven-development source-driven-development doubt-driven-development interview-me incremental-implementation api-and-interface-design accessibility-engineering performance-optimization security-and-hardening documentation-and-adrs context-engineering git-workflow-and-versioning -a claude-code --copy -y
```

Công cụ đi kèm cần cài trên máy để dùng đầy đủ:
- `ui-ux-pro-max`: cần Python 3 (không cần cài package ngoài), tra cứu bằng `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<query>" --stack flutter`.
- `graphify`: cần CLI `graphifyy` (`uv tool install graphifyy`, bản đã cài trên VM là `0.9.133`, có sẵn extractor cho `.dart`). Khi cài skill từ GitHub cần trỏ đúng subpath `tree/v8/skills/graphify` để không copy cả thư mục mã nguồn Python.

| Skill | Nguồn | Commit | Dùng khi nào |
|---|---|---|---|
| `ponytail` | `DietrichGebert/ponytail` | `c01848810e995f356b91dfcf5d1d24fa8c5dda67` | Giữ thay đổi gọn nhất, tránh viết dư lớp trừu tượng và boilerplate. |
| `ponytail-review` | `DietrichGebert/ponytail` | `c01848810e995f356b91dfcf5d1d24fa8c5dda67` | Review diff cùng code liên quan để bắt lỗi logic, thiếu test hoặc over-engineering. |
| `ponytail-audit` | `DietrichGebert/ponytail` | `c01848810e995f356b91dfcf5d1d24fa8c5dda67` | Kiểm toán toàn repo tìm lỗi, chỗ phình to hoặc code rủi ro chưa có test. |
| `ponytail-debt` | `DietrichGebert/ponytail` | `c01848810e995f356b91dfcf5d1d24fa8c5dda67` | Liệt kê các ghi chú `shortcut:` còn nợ kỹ thuật trong repo. |
| `ui-ux-pro-max` | `nextlevelbuilder/ui-ux-pro-max-skill` | `5d580c32798bb449a667760551e4aeec8c257093` | Tra cứu thiết kế UI/UX, màu, typography, UX guideline và chuẩn `--stack flutter`. |
| `design-system` | `nextlevelbuilder/ui-ux-pro-max-skill` | `5d580c32798bb449a667760551e4aeec8c257093` | Thiết kế kiến trúc token 3 lớp và đặc tả trạng thái component cho `flutter_kit`. |
| `graphify` | `Graphify-Labs/graphify` | `93060102f482ff4c757344187fe51b0192bdc3ad` | Dựng và truy vấn đồ thị tri thức codebase/tài liệu (`graphify-out/`). |
| `using-superpowers` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Meta-skill nhắc kiểm tra và kích hoạt đúng skill trước khi bắt tay làm việc. |
| `brainstorming` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Chốt ý tưởng và thiết kế widget/feature trước khi lập kế hoạch hay viết code. |
| `writing-plans` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Lập kế hoạch triển khai nhiều bước rõ ràng trước khi sửa code. |
| `executing-plans` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Thực thi kế hoạch theo từng đợt kèm điểm kiểm chứng. |
| `test-driven-development` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Viết test đỏ trước, cài đặt tối thiểu cho xanh rồi mới refactor. |
| `verification-before-completion` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Chạy lệnh kiểm chứng thực tế trước khi báo hoàn thành. |
| `requesting-code-review` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Tự review đối chiếu spec/contract trước khi hoàn tất tính năng lớn. |
| `receiving-code-review` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Xử lý góp ý review có kiểm chứng kỹ thuật, không sửa mù quáng. |
| `dispatching-parallel-agents` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Chia việc song song cho nhiều subagent khi các task độc lập nhau. |
| `subagent-driven-development` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Chạy kế hoạch gồm các task độc lập bằng subagent kèm review từng bước. |
| `finishing-a-development-branch` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Hoàn tất nhánh công việc sạch sẽ sau khi toàn bộ test đã xanh. |
| `writing-skills` | `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | Viết hoặc cải thiện skill riêng của repo theo chuẩn chất lượng. |
| `spec-driven-development` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Viết spec rõ phạm vi và edge case cho widget/feature trước khi code. |
| `constraint-driven-development` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Giữ vững ngưỡng chất lượng, ngăn hạ chuẩn test hay dùng `// ignore:`. |
| `source-driven-development` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Tra tài liệu chính thức đúng phiên bản cài đặt trước khi viết code. |
| `doubt-driven-development` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Phản biện lại giả định cho logic nhạy cảm (auth refresh, tiền tệ, formatter). |
| `interview-me` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Hỏi rõ từng câu một khi yêu cầu còn mơ hồ trước khi chốt thiết kế. |
| `incremental-implementation` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Chia nhỏ triển khai thành từng lát cắt kiểm chứng được. |
| `api-and-interface-design` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Thiết kế public API gọn, bền vững cho widget và helper trong `lib/`. |
| `accessibility-engineering` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Rà soát tương phản, `Semantics`, touch target, cỡ chữ 2.0 và giảm chuyển động. |
| `performance-optimization` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Đo và tối ưu hiệu năng khung hình cho animation và danh sách dài. |
| `security-and-hardening` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Kiểm tra bảo mật cho auth, token storage, validate input ở ranh giới. |
| `documentation-and-adrs` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Giữ dartdoc và bảng quyết định trong `docs/ARCHITECTURE.md` khớp code. |
| `context-engineering` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Tối ưu file ngữ cảnh và quy tắc cho agent. |
| `git-workflow-and-versioning` | `addyosmani/agent-skills` | `702dac3bb2282d8c88c003acb15070e21331cd08` | Tổ chức commit gọn, lịch sử sạch và đánh phiên bản `flutter_kit`. |

Lưu ý chung:

- Frontmatter của cả 12 skill `flutter/agent-plugins` ghi `model: models/gemini-3.1-pro-preview`, tức nội dung do AI sinh. Ví dụ code trong skill chưa được kiểm trên repo này.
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
| `ui-ux-pro-max` | `data/stacks/flutter.csv` viết theo Flutter 3.44: dùng `_formKey.currentState!.validate()`, `mockito`/`mocktail`, `Provider`/`BLoC`, `Platform.isIOS` (`dart:io`), `cached_network_image`, `Theme.of(context)`. | Repo. | Giữ nguyên kiến trúc và quy tắc repo: import `material_ui`/`cupertino_ui`, đọc token qua `lib/src/theme/theme_context.dart`, cấm `!`, dùng fake viết tay thay mockito, dùng Riverpod 3 trong `example/` và không dùng `dart:io` trong `lib/` để Widget Preview chạy được. |
| `design-system` | Ví dụ dùng CSS variables, Tailwind và tạo slide thuyết trình. | Repo. | Chỉ áp dụng kiến trúc token 3 lớp và đặc tả trạng thái component lên `ThemeExtension` trong `lib/src/theme/kit_tokens.dart`; bỏ phần CSS/Tailwind/slide. |
| `ponytail` | Cho phép bỏ test với thay đổi nhỏ ("Trivial changes need none") và để comment `shortcut:`. | Repo. | Dùng `ponytail` để cắt code thừa và lớp trừu tượng không cần thiết, nhưng mọi widget/animation mới vẫn phải đạt đủ tiêu chí "Xong khi" của `CLAUDE.md`, `add-widget` và `add-animation` (test, preview, gallery, `dart format`, `flutter analyze`, `flutter test`). |
| `using-superpowers`, `superpowers` | Gọi `superpowers:systematic-debugging` cho bug; dùng git worktree hoặc đề nghị commit/push; ví dụ test bằng `npm test`/`pytest`. | Repo. | Bug theo skill riêng `debug-with-evidence` của repo; kiểm chứng bằng `dart format`, `flutter analyze`, `flutter test` ở gốc và `example/`; luôn hỏi trước khi `git commit`/`git push`; không tạo worktree trong môi trường không hỗ trợ. |
| `accessibility-engineering`, `performance-optimization` | Ví dụ web (`axe-core`, ARIA, Core Web Vitals). | Repo. | Áp dụng nguyên lý cho Flutter: `Semantics`, tương phản trên `KitTheme.light()`/`dark()`, touch target, `TextScaler.linear(2.0)`, `context.reduceMotion`, và Flutter DevTools Performance (<16 ms/frame ở profile mode). |
| `constraint-driven-development`, `documentation-and-adrs` | Đề xuất tạo `CONSTRAINTS.md` và thư mục `docs/adr/` riêng. | Repo. | Ràng buộc đã đặt trong `CLAUDE.md` và `docs/ARCHITECTURE.md`; quyết định kiến trúc ghi vào mục 11 ("Bảng quyết định") của `docs/ARCHITECTURE.md`, không tạo file song song khi chưa cần. |
| `graphify` | Sinh thư mục `graphify-out/` (`graph.html`, `GRAPH_REPORT.md`, `graph.json`). | Repo. | Đã thêm `graphify-out/` vào `.gitignore` để không vô tình commit file sinh ra; chỉ dựng đồ thị khi cần khảo sát toàn codebase hoặc nối nhiều tài liệu. |

## 3. Skill cố ý không cài

| Skill hoặc plugin | Lý do |
|---|---|
| `flutter-apply-architecture-best-practices` | Dạy ViewModel bằng `ChangeNotifier` và DI bằng `provider`, trái với Riverpod. |
| `flutter-use-http-package` | Dạy gói `http`, trái với `dio`. |
| `flutter-implement-json-serialization` | Dạy viết tay `fromJson`/`toJson`, trái với `freezed`. |
| Plugin `dart-and-flutter` cho Claude Code | Cài kèm cả ba skill trên. Vì vậy repo cài skill lẻ và thêm Dart MCP server riêng. |
| `ponytail-gain`, `ponytail-help`, `ponytail-task-to-pr` (`DietrichGebert/ponytail`) | Chỉ hiển thị benchmark/hướng dẫn hoặc tự động đẩy PR GitHub (trái quy tắc hỏi trước khi push). |
| `ui-styling`, `banner-design`, `brand`, `design`, `slides` (`nextlevelbuilder/ui-ux-pro-max-skill`) | Chuyên về web Tailwind/shadcn, banner quảng cáo, bộ nhận diện thương hiệu và slide HTML — không thuộc phạm vi thư viện widget Flutter. |
| `systematic-debugging`, `using-git-worktrees`, `diagnosing-superpowers` (`obra/superpowers`) | `systematic-debugging` trùng skill riêng `debug-with-evidence`; worktree không dùng mặc định trên Windows/remote VM; `diagnosing-superpowers` chỉ dùng để báo lỗi lên repo gốc superpowers. |
| `test-driven-development`, `using-agent-skills`, `debugging-and-error-recovery`, `planning-and-task-breakdown`, `idea-refine`, `code-simplification`, `code-review-and-quality` (`addyosmani/agent-skills`) | Trùng tên hoặc trùng vai trò trực tiếp với `superpowers`, `ponytail` và `debug-with-evidence` đã cài. |
| `frontend-ui-engineering`, `browser-testing-with-devtools`, `ci-cd-and-automation`, `shipping-and-launch`, `observability-and-instrumentation`, `deprecation-and-migration` (`addyosmani/agent-skills`) | Thuộc web/DevTools trình duyệt hoặc CI/CD và phát hành production — ngoài phạm vi `docs/SCOPE.md`. |

## 4. Skill riêng của repo

Nằm trong `.claude/skills/`, viết theo `docs/ARCHITECTURE.md`.

| Skill | Dùng khi nào |
|---|---|
| `add-widget` | Thêm hoặc sửa một widget trong `lib/src/widgets/`. |
| `add-animation` | Thêm chuyển động hoặc widget trong `lib/src/motion/`. |
| `add-feature` | Thêm logic mẫu trong `example/lib/features/`. |
| `debug-with-evidence` | Có bug, test đỏ, lỗi build hoặc hành vi khác mong đợi. |

Skill mới chưa hiện trong phiên thì gõ `/reload-skills` (Claude Code) hoặc mở phiên mới (Antigravity).
