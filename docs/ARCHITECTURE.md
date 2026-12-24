# Kiến trúc

Cập nhật 2026-12-24. File này quy định chỗ đặt code, chiều phụ thuộc và cách làm cho từng loại việc. Mỗi việc chỉ có một cách làm. Muốn đổi thì sửa file này trước, ghi vào bảng quyết định ở cuối.

## 1. Repo là gì

- Repo là **một package Flutter** tên `flutter_kit`, kèm **một app** trong `example/`.
- `lib/` chỉ chứa UI, animation và helper. App khác thêm `flutter_kit` qua git dependency trong `pubspec.yaml` rồi import `package:flutter_kit/flutter_kit.dart`.
- `lib/` **không** phụ thuộc Riverpod, dio, go_router, freezed hay plugin native, để app dùng nó không bị kéo theo các gói đó.
- Logic cần các gói trên nằm trong `example/lib/`. App khác dùng bằng cách copy thư mục cần thiết.
- `example/` vừa là gallery (mỗi widget một trang xem thử), vừa là app mẫu chạy được với backend `nest-kit`.

## 2. Cây thư mục đích

```text
lib/
  flutter_kit.dart    export công khai
  src/
    theme/            màu, chữ, khoảng cách, thời lượng và spring
    widgets/          input, display, feedback, list, navigation
    motion/           widget animation
    utils/            extension và helper thuần
test/
example/              app gallery, đồng thời là nơi để logic mẫu
  lib/
    gallery/          mỗi widget một trang xem thử
    core/             dio client, storage, router, env
    features/
      auth/           data / application / presentation
      ...             mỗi feature chia cùng kiểu
```

Chi tiết thư mục con. Tên file là dự kiến; tạo file nào thì đặt đúng chỗ này.

```text
lib/
  flutter_kit.dart                 chỉ chứa dòng export; không export file *_preview.dart
  src/theme/
    kit_theme.dart                 KitTheme.light(), KitTheme.dark() trả ThemeData đã gắn token
    kit_tokens.dart                các ThemeExtension: KitSpacing, KitRadii, KitDurations, KitSprings, KitBreakpoints, KitColors
    theme_context.dart             extension trên BuildContext để đọc token
    kit_preview.dart               lớp Preview dùng chung, bọc KitTheme sáng và tối; không export
  src/widgets/<nhóm>/              nhóm là input, display, feedback, list, navigation
    kit_<tên>.dart                 một widget công khai mỗi file
    kit_<tên>_preview.dart         các hàm @Preview của widget đó
  src/motion/
    kit_<tên>.dart
    kit_<tên>_preview.dart
  src/utils/
    <kiểu>_x.dart                  date_time_x.dart, num_x.dart, string_x.dart, context_x.dart
test/
  src/                             cùng cấu trúc với lib/src/, file *_test.dart
example/
  l10n.yaml                        cấu hình gen-l10n
  lib/
    main.dart                      ProviderScope và runApp
    app.dart                       MaterialApp.router, theme, localizations
    gallery/
      gallery_page.dart            danh sách mọi trang xem thử
      gallery_scaffold.dart        khung chung: sáng/tối, cỡ chữ, giảm chuyển động
      gallery_settings.dart        provider giữ ba lựa chọn đó, app.dart áp lên cả app
      theme/kit_theme_page.dart    trang xem token của KitTheme
      <nhóm>/kit_<tên>_page.dart   một trang cho mỗi widget, đủ trạng thái
    core/
      env/env.dart                 đọc và kiểm biến --dart-define
      api/                         dioProvider, AuthInterceptor, ApiException, CursorPage
      storage/token_storage.dart   đọc/ghi token bằng flutter_secure_storage
      router/app_router.dart       GoRouter trong provider, redirect, route guard
      l10n/                        app_vi.arb (template), app_en.arb, file sinh ra
      push/, permissions/, cache/, connectivity/
                                   tạo khi làm tới mục tương ứng trong docs/SCOPE.md
    features/<feature>/
      data/                        <feature>_repository.dart, models/
      application/                 <feature>_notifier.dart
      presentation/                <tên>_screen.dart
  test/                            cùng cấu trúc với example/lib/
  integration_test/                test luồng đầu cuối, chỉ chạy Android ở máy này
```

## 3. Trách nhiệm từng thư mục

| Thư mục | Chứa | Không chứa |
|---|---|---|
| `lib/src/theme/` | Token: `ColorScheme` và `TextTheme` sáng/tối, `KitColors` (màu ngữ nghĩa như success, warning), khoảng cách, bo góc, thời lượng, spring của `motor`, breakpoint. Getter đọc token. | Widget. |
| `lib/src/widgets/` | Widget dùng chung, ghép từ `material_ui`/`cupertino_ui`. Chuỗi hiển thị và callback nhận qua tham số. | State toàn cục, gọi mạng, plugin native, chuỗi viết cứng. |
| `lib/src/motion/` | Widget và hàm dựng chuyển động, bao gồm `transitionsBuilder` thuần Flutter để `example/` gắn vào `go_router`. | Import `go_router`. |
| `lib/src/utils/` | Extension và hàm thuần: tiền, ngày/tuần/tháng, thời gian tương đối, bỏ dấu tiếng Việt, lối tắt trên `BuildContext`. | Widget, state. |
| `example/lib/gallery/` | Trang xem thử từng widget và animation, đủ mọi trạng thái, có nút chạy lại cho animation. | Logic gọi API. |
| `example/lib/core/` | Hạ tầng dùng chung cho mọi feature: env, dio, token, router, l10n. | Màn hình của feature. |
| `example/lib/features/<f>/data/` | Repository (class cụ thể, nhận `Dio` qua constructor) và model `freezed`. | Widget, Riverpod Notifier. |
| `example/lib/features/<f>/application/` | Riverpod Notifier và provider của feature. | Widget, gọi `Dio` trực tiếp. |
| `example/lib/features/<f>/presentation/` | Màn hình `ConsumerWidget`, đọc Notifier, dựng UI bằng widget của `flutter_kit`. | Gọi repository trực tiếp. |

## 4. Chiều phụ thuộc

Mũi tên nghĩa là "được phép import".

```text
lib/src/widgets ──► lib/src/motion ──► lib/src/theme ──► material_ui, cupertino_ui, motor
       │                   │
       └───────────────────┴──► lib/src/utils

example/lib/features/<f>/presentation ──► application ──► data ──► example/lib/core
example/lib/**                        ──► package:flutter_kit
example/lib/core/router               ──► features/<f>/presentation, features/auth/application
```

- Mũi tên có tính bắc cầu: `lib/src/widgets` cũng được import `lib/src/theme`.
- `lib/src/motion` không import `lib/src/widgets`. `lib/src/utils` không import thư mục nào khác trong `lib/src`.
- Feature không import feature khác. Thứ hai feature cùng cần thì chuyển vào `example/lib/core/`.
- `example/lib/core/router/` là chỗ duy nhất trong `core/` được import feature, vì nó phải biết màn hình và trạng thái đăng nhập.
- `example/lib/core/api/` không import feature `auth`. Khi refresh lỗi, interceptor xóa token qua `TokenStorage`. Notifier của auth theo dõi `TokenStorage` nên tự chuyển sang trạng thái chưa đăng nhập, và router chuyển về màn hình đăng nhập.

## 5. UI nền: `material_ui` và `cupertino_ui`

- Import `package:material_ui/material_ui.dart` và `package:cupertino_ui/cupertino_ui.dart`. Không import `package:flutter/material.dart` hay `package:flutter/cupertino.dart`: hai thư viện này bị đánh dấu deprecated từ Flutter 3.50.
- Code do `flutter create` sinh ra còn import kiểu cũ thì chuyển bằng `dart fix --apply --code=migrate_design_widgets`.
- Chỉ thêm package bên thứ ba đã chuyển sang `material_ui` hoặc không phụ thuộc Material/Cupertino. Package còn import `package:flutter/material.dart` cần `MaterialUiCompatibilityBridge`, mà bridge này phải dập cảnh báo bằng `// ignore: deprecated_member_use`, trái quy tắc repo.
- Đa ngôn ngữ: `localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates]`, `GlobalMaterialLocalizations` lấy từ `material_ui`. Không import `flutter_localizations`. Không dùng `AppLocalizations.localizationsDelegates` vì Flutter 3.50.0 và 3.50.1 sinh nó từ `flutter_localizations`. `example/l10n.yaml` đặt `nullable-getter: false`.

## 6. Theme và token

- Mọi màu, chữ, khoảng cách, bo góc, thời lượng, spring và breakpoint lấy từ theme. Không viết số hay màu cứng trong widget.
- Token là các `ThemeExtension` trong `lib/src/theme/kit_tokens.dart`, gắn vào `ThemeData` bởi `KitTheme.light()` và `KitTheme.dark()`.
- Widget đọc token qua getter trong `lib/src/theme/theme_context.dart`, ví dụ `context.spacing.md`. Getter ném `StateError` có thông báo rõ nếu `ThemeData` thiếu extension, không trả giá trị mặc định.
- Getter thời lượng và spring tự trả `Duration.zero` và `Motion.instant` của `motor` khi `context.reduceMotion` là `true`. Nhờ vậy mọi animation dùng token đều tôn trọng cài đặt giảm chuyển động.
- `context.reduceMotion` gộp hai cờ của Flutter: `MediaQuery.disableAnimationsOf` cho "Remove animations" của Android và `MediaQuery.reduceMotionOf` cho "Reduce Motion" của iOS. Code trong repo đọc `context.reduceMotion`, không đọc riêng từng cờ.

## 7. Feature trong `example/`

Mỗi feature có 3 lớp. Widget không gọi repository trực tiếp.

| Lớp | Cách làm |
|---|---|
| `data` | Model là class `freezed` (`abstract` hoặc `sealed`) có `fromJson`. Repository là class cụ thể nhận `Dio`, trả model, ném `ApiException` khi API báo lỗi. Không tạo abstract class riêng cho repository: test dùng fake `implements` class cụ thể. |
| `application` | `Notifier` hoặc `AsyncNotifier` của Riverpod 3, provider viết tay (`NotifierProvider`, `AsyncNotifierProvider`, `Provider`) khai báo cùng file. Sau mỗi `await` kiểm `ref.mounted` trước khi gán `state`. |
| `presentation` | `ConsumerWidget`. Dùng `switch` trên `AsyncValue` (`AsyncData`, `AsyncError`, `AsyncLoading`) và xử lý cả trường hợp dữ liệu rỗng, tức đủ 4 trạng thái. |

Quy tắc Riverpod:

- `ProviderScope` ở `example/lib/main.dart` đặt `retry: (_, _) => null`. Riverpod 3 mặc định tự thử lại provider lỗi tới 10 lần; repo tắt để lỗi hiện ra ngay. Test tạo `ProviderContainer` cũng tắt retry như vậy.
- Không dùng tính năng experimental (mutations, offline persistence): API có thể đổi mà không tăng major.
- `AsyncValue.valueOrNull` đã bị bỏ ở Riverpod 3; dùng `switch` hoặc `.value`.
- Test Notifier: `ProviderContainer.test(overrides: [xRepositoryProvider.overrideWithValue(FakeXRepository())])`. Không giả Notifier.

Model:

- `Map<String, dynamic>` chỉ xuất hiện ở chữ ký `fromJson`/`toJson` mà `json_serializable` yêu cầu.
- Một model dùng cho cả API và app, không tách API model với domain model.
- Thời điểm parse từ ISO 8601 UTC, đổi sang giờ địa phương bằng `toLocal()` khi hiển thị. Ngày không kèm giờ (`YYYY-MM-DD`) dùng `JsonConverter` riêng, không ép thành `DateTime` UTC.
- Tiền là model `Money(amount: int, currency: String)` theo contract.
- `errorCode` là enum. Gặp mã không có trong `docs/API_CONTRACT.md` thì parse lỗi và báo rõ, không gán mã mặc định.

## 8. API client

Theo `docs/API_CONTRACT.md`, nằm trong `example/lib/core/api/`.

- Base URL là biến `API_BASE_URL` truyền bằng `--dart-define`, đọc trong `example/lib/core/env/env.dart`, kiểm lúc khởi động; thiếu hoặc sai định dạng thì ném lỗi ngay. Client nối thêm `/api/v1`.
- Lỗi API chuyển thành `ApiException` chứa body lỗi đã parse (`statusCode`, `errorCode`, `message`, `fieldErrors`, `requestId`). Code rẽ nhánh theo `errorCode`.
- `AuthInterceptor` gắn `Authorization: Bearer <accessToken>` vào mọi request trừ các endpoint `/auth/login`, `/auth/register`, `/auth/refresh`.
- **Refresh:** một interceptor lo refresh. Chỉ một request refresh chạy tại một thời điểm, request khác chờ:
  - Khi một request nhận 401 `invalid_token`, interceptor tạo một `Future` refresh nếu chưa có; các request 401 khác chờ đúng `Future` đó.
  - Request bị 401 nhưng token nó gửi đã cũ hơn token hiện tại (một refresh khác vừa xong) thì gửi lại bằng token mới, không refresh thêm.
  - Refresh gọi `POST /auth/refresh` bằng một `Dio` riêng không gắn `AuthInterceptor`. Thành công thì ghi cả hai token mới vào `TokenStorage` trước khi cho các request đang chờ chạy tiếp.
  - Mỗi request gốc được gửi lại đúng một lần sau refresh. Việc gửi lại này là yêu cầu của contract, không phải retry che lỗi. Request gửi lại vẫn 401 thì đăng xuất.
  - Refresh lỗi vì bất kỳ lý do nào (`refresh_token_invalid`, `refresh_token_expired`, `refresh_token_reused`, lỗi mạng) thì xóa token, đăng xuất, trả lỗi gốc cho request.
- 401 khác `invalid_token` (ví dụ `invalid_credentials` khi đăng nhập) không kích hoạt refresh.
- 429 `rate_limited`: hiện lỗi kèm thời gian trong `Retry-After`, không tự gửi lại.
- Token lưu bằng `flutter_secure_storage` trong `example/lib/core/storage/token_storage.dart`, không lưu ở chỗ nào khác.

## 9. Animation

Mỗi loại đúng một công cụ:

| Loại | Công cụ |
|---|---|
| Đổi giá trị đơn giản theo state | `AnimatedContainer`, `AnimatedSwitcher`, `TweenAnimationBuilder` |
| Chuyển trang, phần tử dùng chung | `Hero` và page transition của `go_router` |
| Kéo thả, sheet, nhấn co giãn, thứ cần cảm giác vật lý | `motor` |
| Minh họa phức tạp do designer làm | Lottie |
| Hiệu ứng lặp liên tục như shimmer | `AnimationController` với `repeat()` |

- Thời lượng và spring lấy từ token theme (mục 6).
- Controller tạo trong `initState` và `dispose` trong `dispose`.
- Giảm chuyển động: animation một lần thì nhảy thẳng tới trạng thái cuối; animation lặp thì dừng và hiện trạng thái tĩnh. Hành vi này ghi trong dartdoc của widget.
- Page transition: `lib/src/motion/` cung cấp `transitionsBuilder`; `example/lib/core/router/app_router.dart` gắn vào `CustomTransitionPage` của `go_router`.
- Lottie chưa được thêm. Chỉ thêm khi có file từ designer, và hỏi trước.

## 10. Package đã kiểm

Kiểm lại qua API của pub.dev ngày 2026-12-24, ngay trước khi thêm vào project. Phiên bản trong bảng khớp `pubspec.lock` của gốc và `example/`. "Hỗ trợ 3.50" nghĩa là ràng buộc SDK cho phép Flutter 3.50 / Dart 3.14; chưa package nào được chạy thử trên điện thoại. Riêng `lottie` chưa thêm, số liệu đọc ngày 2026-12-22 và ngày có dấu ≈ là suy từ dòng "x ngày trước".

| Package | Bản mới nhất | Ngày | Publisher | Ràng buộc SDK | Hỗ trợ 3.50 | Quan hệ với `material_ui` | Đặt ở |
|---|---|---|---|---|---|---|---|
| `material_ui` | 1.14.0 | 2026-12-14 | flutter.dev | Dart ≥3.13, Flutter ≥3.47 | Có | Chính nó | `lib/`, `example/` |
| `cupertino_ui` | 1.1.8 | 2026-12-07 | flutter.dev | Dart ≥3.13, Flutter ≥3.47 | Có | Chính nó | `lib/`, `example/` |
| `motor` | 2.0.0 | 2026-12-10 | whynotmake.it | Dart ≥3.5, Flutter ≥3.32 | Theo ràng buộc: có | Không phụ thuộc và không import Material/Cupertino; đã đọc đủ 39 file trong `lib/` ở tag `motor-v2.0.0` | `lib/` |
| `flutter_riverpod` | 3.5.0 | 2026-11-06 | dash-overflow.net | Dart ≥3.12, Flutter ≥3.0 | Có | 3.5.0 đã chuyển import sang `material_ui` | `example/` |
| `go_router` | 18.2.1 | 2026-12-14 | flutter.dev | Dart ≥3.12, Flutter ≥3.44 | Có | 18.0.0 đã chuyển sang `material_ui`/`cupertino_ui` | `example/` |
| `dio` | 5.11.1 | 2026-09-04 | flutter.cn | Dart ≥2.18 | Có | Dart thuần, không dùng UI | `example/` |
| `flutter_secure_storage` | 11.2.0 | 2026-09-16 | steenbakker.dev | Dart ≥3.8, Flutter ≥3.19 | Theo ràng buộc: có | Plugin native, không dùng UI. Android `minSdk` 24 | `example/` |
| `freezed` | 4.0.3 | 2026-10-17 | dash-overflow.net | Dart ≥3.13 | Có | Sinh code, không dùng UI | `example/` (dev) |
| `freezed_annotation` | 3.1.0 | 2025-07-02 | dash-overflow.net | Dart ≥3.0 | Có | Không dùng UI | `example/` |
| `json_serializable` | 6.15.2 | 2026-10-20 | google.dev | Dart ≥3.12 | Có | Sinh code | `example/` (dev) |
| `json_annotation` | 4.12.0 | 2026-05-15 | google.dev | Dart ≥3.9 | Có | Không dùng UI | `example/` |
| `build_runner` | 2.17.2 | 2026-12-16 | tools.dart.dev | Dart ≥3.11 | Có | Công cụ; 2.17.0 đã bị retract | `example/` (dev) |
| `cupertino_icons` | 1.0.9 | 2026-03-25 | flutter.dev | Dart ≥3.9 | Có | Font icon, không phụ thuộc package nào | `example/` |
| `flutter_lints` | 6.0.0 | 2025-05-27 | flutter.dev | Dart ≥3.8 | Có | Bộ luật lint, không dùng UI | gốc (dev), `example/` (dev) |
| `lottie` | 3.8.2 | ≈2026-11-02 | xaha.dev | Dart ≥3.13, Flutter ≥3.47 | Có | Không khai báo `material_ui`; kéo theo `http` và `archive` | Chưa thêm |

Ghi chú:

- `motor`: 2.0.0 là major mới, có nhiều thay đổi phá vỡ so với 1.x (xem MIGRATION.md của package). Bằng chứng duy nhất về 3.50 là pub.dev phân tích package bằng Flutter 3.50.3 / Dart 3.14.3 (150/160 điểm). Mã nguồn ở tag `motor-v2.0.0` (commit `ab59ed0`) chỉ import các thư viện `animation`, `foundation`, `gestures`, `physics`, `rendering`, `scheduler`, `widgets` của `package:flutter/` (kiểm 2026-12-22). CI của package chạy Flutter 3.32 và kênh stable, không ghim 3.50. `motor` không tự đọc cài đặt giảm chuyển động; repo xử lý bằng getter ở mục 6. `MotionDraggable` đã tách sang package `motor_widgets`, chưa dùng.
- `cupertino_icons` và `flutter_lints` có sẵn trong bản mẫu của `flutter create`. `cupertino_icons` giữ `^1.0.8` như bản mẫu của Flutter 3.50.4, dù pub.dev đã có 2.0.0.
- `cupertino_ui` đã khai báo ở gốc. `example/` chưa khai báo; thêm khi code trong `example/` import nó.
- `freezed` 4: class phải là `abstract` hoặc `sealed`; không dùng `final` trong tham số constructor.
- `flutter_secure_storage` 11: `sharedPreferencesName` bị thay bằng `storageNamespace`.
- Không thêm `riverpod_lint`: trên pub.dev nó ghi "unverified uploader" và trỏ tới repo khác với các package Riverpod còn lại.
- `riverpod_annotation` 4.0.8 và `riverpod_generator` 4.0.10 chỉ cần nếu chuyển sang codegen cho Riverpod; hiện repo viết provider tay.
- Công cụ `skills` 1.1.0 (labs.dart.dev) cài skill đi kèm package bằng `dart run skills@ get`. Đây là công cụ dòng lệnh, không phải dependency. Chạy thử ngày 2026-12-24 với các package trong bảng: không package nào kèm skill.

## 11. Bảng quyết định

| Quyết định | Lý do | Ngày |
|---|---|---|
| Repo là package Flutter có app `example/`; `lib/` không phụ thuộc Riverpod, dio, go_router. | App khác dùng UI qua git dependency mà không bị kéo theo các gói đó. | 2026-12-22 |
| Logic cần Riverpod, dio, go_router nằm trong `example/lib/`, dùng bằng cách copy. | Mỗi app tự quyết hạ tầng của nó. | 2026-12-22 |
| UI nền là `material_ui` và `cupertino_ui`; không import `package:flutter/material.dart` hay `cupertino.dart`. | Hai thư viện trong SDK bị deprecated từ Flutter 3.50. | 2026-12-22 |
| Flutter tối thiểu 3.50.2. | 3.50.0 và 3.50.1 sinh `AppLocalizations.localizationsDelegates` từ `flutter_localizations`, dẫn tới cảnh báo deprecated và rơi về tiếng Anh. | 2026-12-22 |
| Không dùng package còn phụ thuộc `package:flutter/material.dart`. | Bridge tương thích cần `// ignore: deprecated_member_use`. | 2026-12-22 |
| Provider Riverpod viết tay, không dùng codegen. | Riverpod 3 coi codegen là tùy chọn. Viết tay ít package hơn và copy sang app khác dễ hơn. | 2026-12-22 |
| Tắt auto-retry của Riverpod ở `ProviderScope` gốc. | Quy tắc repo cấm retry che lỗi. | 2026-12-22 |
| Không dùng mutations và offline persistence của Riverpod. | Đang experimental. | 2026-12-22 |
| Không thêm `riverpod_lint`. | Publisher chưa xác minh trên pub.dev. | 2026-12-22 |
| Repository là class cụ thể; test dùng fake viết tay `implements`; không dùng `mockito`/`mocktail`. | Tài liệu kiến trúc của Flutter khuyên dùng fake. Tài liệu đó cũng khuyên abstract repository, nhưng Dart cho `implements` class cụ thể nên repo không cần thêm lớp trừu tượng. | 2026-12-22 |
| Một model `freezed` cho cả API và app. | App mẫu nhỏ; tách hai loại model chỉ đáng với app lớn. | 2026-12-22 |
| Refresh khi nhận `invalid_token`, dùng chung một `Future` refresh, gửi lại request gốc đúng một lần. | Contract: refresh token dùng một lần, chỉ một refresh được chạy. | 2026-12-22 |
| Đa ngôn ngữ chỉ có trong `example/lib/core/l10n/`, template tiếng Việt, thêm tiếng Anh, `nullable-getter: false`. | `lib/` không mang chuỗi; tránh `!` khi gọi `AppLocalizations.of`. | 2026-12-22 |
| Widget trong `lib/` nhận chuỗi hiển thị qua tham số. | `lib/` không có đa ngôn ngữ. | 2026-12-22 |
| Token là `ThemeExtension`; getter ném `StateError` khi thiếu. | Tiền đề sai thì báo lỗi ngay, không dùng giá trị mặc định. | 2026-12-22 |
| Giảm chuyển động xử lý trong getter thời lượng và spring. | Một chỗ duy nhất, mọi animation đều theo. | 2026-12-22 |
| Preview đặt ở file `*_preview.dart` riêng, không export. | Hàm preview phải public; để chung file widget sẽ lộ ra API của package. | 2026-12-22 |
| Shimmer và hiệu ứng lặp dùng `AnimationController.repeat()`. | Bảng công cụ animation chưa có loại lặp liên tục. | 2026-12-22 |
| Giữ `motor` 2.0.0, khóa `^2.0.0`. Đầu giai đoạn 4 thử `KitPressable` và `KitSpringSheet` ở profile mode trên Android trước khi làm tiếp. | Bằng chứng duy nhất về Flutter 3.50 là phân tích tĩnh của pub.dev; chưa ai chạy thật. | 2026-12-22 |
| Chưa thêm Lottie. | Chưa có file từ designer. | 2026-12-22 |
| Công tắc của gallery ghi đè `MediaQuery` ở phía trên `MaterialApp`, lựa chọn nằm trong provider. | Dialog và bottom sheet mở ở Navigator gốc cũng đổi theo. Chưa bấm công tắc nào thì app theo cài đặt máy. | 2026-12-24 |
| `example/` không khai báo `intl`. | Chỉ file do gen-l10n sinh ra import nó, và `material_ui` đã kéo theo. Code viết tay cần `intl` thì khai báo và kiểm như mọi package. | 2026-12-24 |
| Cờ giảm chuyển động là `context.reduceMotion`, gộp cờ của Android và của iOS. | "Reduce Motion" của iOS không bật `MediaQuery.disableAnimationsOf`, nên đọc một cờ thì bỏ sót iPhone. | 2026-12-24 |
