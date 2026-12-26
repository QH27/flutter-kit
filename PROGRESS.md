# Tiến độ

Cập nhật 2026-12-24. File này theo dõi từng mục của `docs/ROADMAP.md`. Tiếp tục sau gián đoạn thì đọc file này và `git diff` trước, không làm lại mục đã DONE.

- **Kế hoạch:** `docs/ROADMAP.md`, giai đoạn 1 đến 5. Giai đoạn 0 đã xong.
- **Lệnh kiểm cuối:** `flutter analyze` (typecheck) và `flutter test` (test), chạy ở gốc và trong `example/`, theo phần "xong" của `CLAUDE.md`. Yêu cầu gốc để trống tên lệnh nên lấy theo `CLAUDE.md`.
- **Trạng thái:** DONE là xong và có bằng chứng. BLOCKED là không làm tiếp được, kèm lý do và bằng chứng. TODO là chưa làm.

## Tóm tắt

### Đã xong

- Giai đoạn 0: commit `15deacf`, đã push lên `origin/main`.
- 1.1: Flutter 3.50.4 (Dart 3.14.4) đã cài và chạy được, xem E4.
- Android Studio, Android SDK và license đã đạt trong `flutter doctor`, xem E5.
- 1.2: Dart MCP server đã khai báo trong `.mcp.json`, khởi động và trả lời được, xem E8.
- 1.3 đến 1.8 và 1.10 đến 1.12: project gốc và `example/` đã tạo, package đã thêm, analyzer strict đã bật, `flutter analyze` và `flutter test` sạch ở cả hai nơi (E6), build Android được (E7).
- 1.9: `motor` 2.0.0 không import Material/Cupertino của SDK, đã đọc đủ 39/39 file ở tag `motor-v2.0.0`.
- `flutter run` đã chạy trên máy ảo Android, theo yêu cầu của người dùng, xem E9.
- Đã push tới `ea8906b` ngày 2026-12-24.
- Phiên Claude Code mới kết nối được server `dart`, xem E10.
- 2.1 đến 2.3: theme và token, khung gallery, đa ngôn ngữ. Test sạch (E11), đã xem trên máy ảo (E12).

### Đang làm

- Nối điện thoại Android thật (1.X): người dùng bật USB debugging và cắm cáp. Sau đó agent kiểm bằng `flutter devices`.
- Giai đoạn 2. Người dùng đồng ý bắt đầu khi điều kiện điện thoại của giai đoạn 1 còn mở (2026-12-24): họ chọn chạy thử trên máy ảo trước, rồi mở phiên làm bước 1 đến 3.

### Tiếp theo

- 1.X: cắm điện thoại rồi chạy `cd example; flutter run`.
- 2.4 đến 2.6: `example/lib/core/`, feature `auth`, nối `nest-kit`.

### Chờ người dùng quyết

- **Thanh điều hướng 3 nút của Android.** Màu thanh này chốt lúc app khởi động. Đổi nền khi app đang chạy thì thanh vẫn giữ màu cũ; mở app khi máy đã ở nền tối thì đúng (E12).

### Lỗi đang điều tra

- Không có. Lỗi cài NDK đã xử lý, xem E7.

## Bằng chứng dùng chung

**E1. Máy chưa có Flutter và Dart** (2026-12-22). Đã giải quyết ngày 2026-12-23, xem E4.

```
flutter : The term 'flutter' is not recognized as the name of a cmdlet, function, script file, or operable program.
dart : The term 'dart' is not recognized as the name of a cmdlet, function, script file, or operable program.
where.exe flutter dart -> INFO: Could not find files for the given pattern(s).
```

`FLUTTER_ROOT` trống. PATH của process, user và machine không có mục nào chứa `flutter`, `dart`, `puro` hay `fvm`.

**E2. Shell của agent không có lệnh `claude`** (2026-12-22):

```
claude : The term 'claude' is not recognized as the name of a cmdlet, function, script file, or operable program.
```

**E3. Lệnh kiểm cuối không chạy được** (2026-12-22, ở gốc repo). Đã giải quyết ngày 2026-12-24, xem E6.

```
== flutter analyze (ở gốc) ==
ERROR: The term 'flutter' is not recognized as the name of a cmdlet, function, script file, or operable program. Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
== flutter test (ở gốc) ==
ERROR: The term 'flutter' is not recognized as the name of a cmdlet, function, script file, or operable program. Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
example/ tồn tại: False | pubspec.yaml tồn tại: False
```

**E4. Flutter đã cài** (2026-12-23). Agent cài theo yêu cầu của người dùng: tải `flutter_windows_3.50.4-stable.zip` từ kho phát hành chính thức, SHA-256 khớp, giải nén vào `%USERPROFILE%\develop\flutter`, thêm thư mục `bin` vào Path của user. `PUB_CACHE` và `ANDROID_HOME` trỏ vào `pub-cache` và `android-sdk` trong `%USERPROFILE%\develop\`.

```
Flutter 3.50.4 • channel stable • https://github.com/flutter/flutter.git
Framework • revision fd84ba6db8 (4 days ago) • 2026-12-18 15:50:26 -0800
Engine • hash 6aa67838bbe1e919781ec2a6ce134be17d726f7e (revision 9cd60c2018) (7 days ago) • 2026-12-15 23:03:13.000Z
Tools • Dart 3.14.4 • DevTools 2.61.0

Dart SDK version: 3.14.4 (stable) (Tue Dec 15 00:00:34 2026 -0800) on "windows_x64"
```

`flutter doctor -v` cùng ngày: đạt Flutter, Windows Version, Chrome, Connected device, Network resources. Chưa đạt Android toolchain, vì chưa có SDK ở `ANDROID_HOME` (đã giải quyết, xem E5). Visual Studio chưa cài, chỉ cần khi build app Windows.

**E5. Android toolchain đã đạt** (2026-12-24). Người dùng đồng ý Android SDK License Agreement, rồi agent cài:

- Android Studio 2026.2.3.7 bằng winget.
- Command-line tools 24.0, `platform-tools` 37.0.3, `platforms/android-36`, `build-tools/36.0.0` trong `ANDROID_HOME`. Bản command-line tools này thay `sdkmanager` bằng lệnh `android sdk install`.
- `flutter config --android-studio-dir` trỏ tới Android Studio. Flutter lấy Java đi kèm Android Studio, nhưng chỉ tự tìm thấy sau khi Android Studio được mở lần đầu.

```
[√] Android toolchain - develop for Android devices (Android SDK version 36.0.0)
    • Platform android-36, build-tools 36.0.0
    • Java version OpenJDK Runtime Environment (build 25.0.4.1+-16960414-b635.79)
    • All Android licenses accepted.
```

Chưa kiểm chứng: chạy trên điện thoại, vì chưa cắm điện thoại. Build app Android: xem E7.

**E6. Project đã tạo, analyze và test sạch** (2026-12-24).

- `git status` sạch trước khi tạo, ở commit `616d4f3`. Hai lệnh `flutter create` của 1.4 và 1.5 đều exit 0.
- Ngay sau đó, `git diff --stat -- CLAUDE.md docs .claude PROGRESS.md SETUP_PROMPT.md skills-lock.json` không in gì: không file có sẵn nào bị đổi. `docs/ARCHITECTURE.md` (mục 10) và `CLAUDE.md` (phần lệnh) được sửa có chủ đích sau bước này.
- `dart fix --dry-run --code=migrate_design_widgets .` báo `Nothing to fix!`: bản mẫu của Flutter 3.50.4 đã import `material_ui`. Tìm import cũ trong `lib/`, `test/`, `example/lib/`, `example/test/` không có kết quả.
- Mức tối thiểu trong `pubspec.yaml`: Flutter 3.50.2 và Dart 3.14.2, là bản Dart đi kèm Flutter 3.50.2.
- So bằng script: 14 package trong bảng ở mục 10 của `docs/ARCHITECTURE.md` khớp phiên bản trong `pubspec.lock` của gốc và `example/`. Dòng còn lại là `lottie`, chưa thêm.
- `skills get` chạy trong một bản sao tạm ngoài repo, báo `No skills found.`

```
dart format --set-exit-if-changed .  -> Formatted 4 files (0 changed)
flutter analyze (gốc)                -> No issues found!
flutter analyze (example/)           -> No issues found!
flutter test (gốc)                   -> 1 test, All tests passed!
flutter test (example/)              -> 1 test, All tests passed!
```

Hai test này là test mẫu của `flutter create` (class `Calculator` và app đếm số). Chúng chỉ chứng minh project chạy được; giai đoạn 2 thay bằng test thật.

`cd example; dart run build_runner build` cũng exit 0 (`wrote 0 outputs`, vì chưa có model nào).

**E7. Build Android chạy được, sau khi xử lý lỗi cài NDK** (2026-12-24). Kịch bản: `cd example; flutter build apk --debug --target-platform android-arm64`.

- **Phát hiện:** lần đầu dừng ở `Android sdkmanager did not install NDK 28.2.13676358`. Ngay trước đó `sdkmanager` in `Package ndk not found. Package 28.2.13676358 not found.`: tên gói `ndk;28.2.13676358` bị tách làm hai.
- **Bằng chứng:** cho `sdkmanager.bat` gọi một file giả chỉ in lại tham số. Tên gói không có ngoặc kép thì file đó nhận `"ndk" "28.2.13676358"`; có ngoặc kép thì nhận `"ndk/28.2.13676358"`.
- **Nguyên nhân gốc:** hàm `maybeHandleToolNdkProvisioning` trong `FlutterPluginUtils.kt` của Flutter 3.50.4 truyền tên gói không có ngoặc kép, còn `sdkmanager.bat` của command-line tools 24.0 tách tham số ở dấu `;`. Không phải lỗi của repo.
- **Cách sửa:** cài sẵn đúng bản NDK bằng lệnh `android`. Flutter thấy NDK đã có thì bỏ qua bước lỗi. Không sửa file nào trong repo.
- **Kiểm chứng:** chạy lại đúng kịch bản, exit 0. Gradle tự cài thêm Platform 35 và CMake 3.22.1, cùng license `android-sdk-license`.

```
√ Built build\app\outputs\flutter-apk\app-debug.apk
package: name='com.example.example' versionCode='1' versionName='1.0.0' ... compileSdkVersion='36'
minSdkVersion:'24'
targetSdkVersion:'36'
```

Nâng Flutter lên bản cần NDK khác thì lỗi này có thể lặp lại. Khi đó chạy lệnh dưới với phiên bản ghi trong thông báo lỗi:

```powershell
& "$env:ANDROID_HOME\cmdline-tools\latest\bin\android.exe" --no-metrics "--sdk=$env:ANDROID_HOME" sdk install ndk/28.2.13676358
```

**E8. Dart MCP server đã khai báo và trả lời được** (2026-12-24). Người dùng yêu cầu agent tạo `.mcp.json`, thay cho lệnh `claude mcp add` không có trên máy (E2, kiểm lại cùng ngày vẫn không có).

Thử bằng một client MCP viết tạm ngoài repo, khởi động server không qua shell:

```
cmd /c dart mcp-server (đúng như .mcp.json)
  initialize                -> dart and flutter tooling 1.2.2, sau 2 giây
  tools/list                -> 14 công cụ
  tools/call analyze_files  -> "No errors" (chạy trên repo này)
dart mcp-server (gọi thẳng) -> ENOENT
```

Gọi thẳng lỗi vì trên Windows `dart` là file `dart.bat`, nên `.mcp.json` gọi qua `cmd /c`.

Lúc đó chưa kiểm được server trong một phiên Claude Code thật, vì phiên đang chạy mở trước khi có file. Đã kiểm sau đó, xem E10.

**E9. App chạy được trên máy ảo Android** (2026-12-24). Người dùng yêu cầu chạy thử trên máy ảo trước.

- Máy ảo `flutter_kit_medium`: mẫu Medium Phone, 1080×2400, 4 nhân, 2 GB RAM, Android 16 (API 36) bản không có Google Play. Emulator và bản Android đều thuộc license `android-sdk-license`.
- Tăng tốc dùng được ngay, không cần bật tính năng `HypervisorPlatform` của Windows: `emulator -accel-check` báo `WHPX(10.0.26300) is installed and usable.`
- `cd example; flutter run -d emulator-5554 --no-resident`: exit 0, app mở, log của app không có lỗi. Bấm nút 3 lần, số đếm từ 0 lên 3.
- Widget test mẫu chạy trên máy ảo bằng `flutter run -t test/widget_test.dart`: hỏng khi vừa mở app, qua 2/2 lần khi chạy lại trong cửa sổ đã mở, cùng một APK.
  - Lỗi: `Invisible SemanticsNodes should not be added to the tree`, với gốc là `Rect.fromLTRB(0.0, 0.0, 0.0, 0.0)`.
  - Nguyên nhân: test vẽ khung đầu tiên trước khi Android gửi kích thước cửa sổ. App không lỗi, và `flutter test` trên máy tính vẫn qua (E6).
  - Test trên thiết bị sẽ viết bằng `integration_test`, theo cấu trúc ở `docs/ARCHITECTURE.md`. Cách đó có gặp lỗi này không: chưa kiểm chứng.

Mở lại máy ảo:

```powershell
& "$env:ANDROID_HOME\emulator\emulator.exe" -avd flutter_kit_medium -no-metrics
```

**E10. Phiên Claude Code mới kết nối được server `dart`** (2026-12-24). Phiên này mở sau khi có `.mcp.json`. Công cụ của server hiện ra và gọi được:

```
analyze_files (cả repo)    -> No errors
read_package_uris (motor)  -> đọc được motor.dart và pubspec.yaml của bản 2.0.0
dtd connect                -> nối được vào app đang chạy trên máy ảo
hot_reload, hot_restart    -> succeeded
get_runtime_errors         -> No runtime errors found.
```

**E11. Theme, gallery và đa ngôn ngữ qua đủ bộ kiểm** (2026-12-24), chạy trên code cuối:

```
dart format --set-exit-if-changed . (gốc)      -> 0 changed
dart format --set-exit-if-changed . (example/) -> 0 changed
flutter analyze (gốc và example/)              -> No issues found!
flutter test (gốc)                             -> 38 test, All tests passed!
flutter test (example/)                        -> 15 test, All tests passed!
```

- Token: mọi getter ném `StateError` khi `ThemeData` thiếu extension; getter thời lượng trả `Duration.zero` và getter spring trả `Motion.instant` khi bật giảm chuyển động.
- Giảm chuyển động của iOS: theo mã nguồn Flutter 3.50.4, "Reduce Motion" chỉ bật `MediaQueryData.reduceMotion`, không bật `disableAnimations`. Người dùng chọn theo cả hai cờ (2026-12-24), nên có `context.reduceMotion` gộp chúng lại; token và công tắc gallery đều đọc cờ này. Trước khi sửa, cả ba test dùng cờ iOS đều đỏ.
- Gallery: có test cho từng công tắc, cho việc theo cài đặt máy khi chưa bấm gì, cho lựa chọn giữ nguyên khi sang trang khác và trong bottom sheet. Bỏ từng cài đặt khỏi `example/lib/app.dart` thì test của cài đặt đó đỏ.
- Đa ngôn ngữ: test máy đặt tiếng Việt, tiếng Anh và tiếng Pháp. Ngôn ngữ app không có thì dùng tiếng Anh, vì gen-l10n xếp `en` trước `vi`.
- Lỗi test bắt được: hàng chọn cỡ chữ tràn 29 px ở màn hình 320 × 568 với chữ 2.0, vì `Row` cho `SegmentedButton` bề rộng vô hạn. Đã bọc `Flexible`.
- Không file nào trong `lib/`, `test/`, `example/lib/`, `example/test/` import `package:flutter/material.dart` hay `package:flutter/cupertino.dart`. Không thêm package nào.

**E12. Gallery chạy trên máy ảo `flutter_kit_medium`** (2026-12-24), `cd example; flutter run -d emulator-5554`. Xem bằng ảnh chụp màn hình, log của app không có lỗi.

- Bấm công tắc nền tối và ba mức cỡ chữ: cả app đổi ngay, sang trang khác vẫn giữ.
- Giảm chuyển động, xem ở trang `KitTheme` với animation làm chậm 10 lần. Tắt: ba chấm tròn chạy lệch nhau theo 150, 300 và 500 ms. Bật: nhãn về 0 ms, chấm tới đích ngay khung hình đầu.
- Chưa bấm công tắc nào: app theo cài đặt máy. Đã thử nền tối, cỡ chữ 1.5 và `transition_animation_scale` bằng 0, đặt qua `adb`. Lúc máy tắt animation, công tắc giảm chuyển động hiện đang bật; bấm tắt thì thời lượng về lại 150, 300 và 500 ms.
- Tiếng Anh theo ngôn ngữ của máy; tiếng Việt khi đặt riêng cho app bằng `adb shell cmd locale set-app-locales`.
- Màn hình rộng 320 dp với chữ 2.0: không tràn, nhãn dài nhất hiện đủ.
- Công tắc giảm chuyển động của gallery chỉ tác động tới animation dùng token. Animation của chính Flutter, như chuyển trang và gợn sóng khi bấm, đọc thẳng cài đặt máy.
- `KitPreview`: `flutter widget-preview start --web-server` với một file preview tạm hiện đúng cặp sáng và tối, cả bản chữ 2.0. Lệnh này tự thêm `.widget_preview/` vào `.gitignore` ở gốc. Chạy không có `--web-server` (mở Chrome): chưa kiểm chứng.
- Đã trả cài đặt máy ảo về như cũ.

## Chi tiết

### Giai đoạn 1. Khởi tạo

| Mục | Việc | Trạng thái | Lý do và bằng chứng |
|---|---|---|---|
| 1.1 | Cài Flutter 3.50.x, tối thiểu 3.50.2 | DONE | Flutter 3.50.4, Dart 3.14.4: E4. |
| 1.2 | Thêm Dart MCP server | DONE | `.mcp.json` có mục `dart`, server trả lời được: E8. Việc kiểm trong phiên mới tính ở 1.X. |
| 1.3 | `git status` sạch trước khi tạo project | DONE | Sạch ở commit `616d4f3`: E6. |
| 1.4 | `flutter create --template=package --project-name flutter_kit .` | DONE | Exit 0: E6. README, CHANGELOG và LICENSE còn là bản mẫu; license do người dùng chọn. |
| 1.5 | `flutter create --org com.example --platforms android,ios example`, thêm path dependency | DONE | Exit 0; `example/pubspec.yaml` có `flutter_kit` với `path: ../`: E6. |
| 1.6 | So `git diff` của `CLAUDE.md`, `docs/`, `.claude/skills/` | DONE | Không file nào đổi: E6. |
| 1.7 | `dart fix --apply --code=migrate_design_widgets` | DONE | Chạy `--dry-run` báo không có gì để sửa nên không cần `--apply`: E6. |
| 1.8 | Thêm package, kiểm lại pub.dev ngay lúc thêm | DONE | Bảng package đã cập nhật và khớp `pubspec.lock`: E6. |
| 1.9 | Kiểm `motor` 2.0.0 không import `package:flutter/material.dart` hay `package:flutter/cupertino.dart` | DONE | Xem mục "Bằng chứng cho 1.9" bên dưới. |
| 1.10 | `analysis_options.yaml` với 3 cờ strict | DONE | Đặt ở gốc và `example/`, `flutter analyze` sạch: E6. |
| 1.11 | Android `minSdk` tối thiểu 24 | DONE | Mặc định của Flutter 3.50.4 đã là 24, nên không sửa file; đọc từ APK: E7. |
| 1.12 | `dart run skills@ get` | DONE | Không package nào kèm skill, nên không có gì để chọn: E6. |
| 1.X | Điều kiện "Xong khi" của giai đoạn 1 | TODO | Còn một điều kiện, chờ người dùng cắm máy: `flutter run` trên điện thoại Android (đã chạy được trên máy ảo: E9). Các điều kiện khác đã đạt: E4, E6, E10. |

**Bằng chứng cho 1.9** (2026-12-22):

- Ref: tag `motor-v2.0.0` trong repo GitHub `whynotmake-it/rivership`, commit `ab59ed06486f3d5cd90b2f13bd20833e6a2cb90c`. `packages/motor/pubspec.yaml` ở tag này ghi `version: 2.0.0`; dependencies là `clock`, `fixed_ticker`, `flutter` (SDK), `meta`.
- Đọc 39/39 file `.dart` trong `packages/motor/lib/`, không file nào lỗi khi tải.
- Toàn bộ import và export dạng `package:flutter/` chỉ gồm `animation.dart`, `foundation.dart`, `gestures.dart`, `physics.dart`, `rendering.dart`, `scheduler.dart`, `widgets.dart`.
- Không file nào import hay export `package:flutter/material.dart`, `package:flutter/cupertino.dart`, `package:material_ui` hay `package:cupertino_ui`.
- Giới hạn: ba file `src/motion.dart`, `src/controllers/track_controller.dart` và `src/simulations/step_playback.dart` bị cắt phần cuối khi đọc. Phần đầu file, nơi Dart bắt buộc đặt mọi import và export, vẫn đọc nguyên văn.
- Mục này không chứng minh `motor` chạy đúng trên Flutter 3.50. Phần đó vẫn là việc đầu tiên của giai đoạn 4.

### Giai đoạn 2. Nền

| Mục | Việc | Trạng thái | Lý do và bằng chứng |
|---|---|---|---|
| 2.1 | Theme và token trong `lib/src/theme/` | DONE | E11, E12. Màu gốc `0xFF1565C0` do agent chọn, đổi ở một chỗ trong `kit_theme.dart`. iOS: chưa kiểm chứng; cờ "Reduce Motion" mới thử bằng test giả lập. |
| 2.2 | Khung gallery trong `example/lib/gallery/` | DONE | E11, E12. Có thêm trang `KitTheme` để xem token và thử công tắc. iOS: chưa kiểm chứng. |
| 2.3 | Đa ngôn ngữ trong `example/lib/core/l10n/` | DONE | E11, E12. iOS: chưa kiểm chứng, và `Info.plist` chưa khai báo `CFBundleLocalizations`. |
| 2.4 | `example/lib/core/`: env, dio, token, router; `ProviderScope` tắt retry | TODO | `ProviderScope` tắt retry đã có trong `example/lib/main.dart`. Khi thêm router: đổi `MaterialApp` trong `app.dart` sang `MaterialApp.router` và thay `Navigator.push` trong `gallery_page.dart`. |
| 2.5 | Feature `auth` | TODO | Cần 2.4 và field của `user` lấy từ `nest-kit`. |
| 2.6 | Nối `nest-kit` qua `adb reverse` | TODO | Cần điện thoại thật và `nest-kit` chạy ở máy; `nest-kit` nằm ngoài thư mục này. |
| 2.X | Điều kiện "Xong khi" của giai đoạn 2 | TODO | Đã đạt hai điều kiện: test token theme, và gallery chuyển được sáng/tối, cỡ chữ, giảm chuyển động. Các điều kiện còn lại thuộc 2.4 đến 2.6. |

### Giai đoạn 3 đến 5

| Mục | Trạng thái | Lý do và bằng chứng |
|---|---|---|
| Giai đoạn 3. Form và list | TODO | Cần giai đoạn 2. |
| Giai đoạn 4. Animation | TODO | Cần giai đoạn 3. Việc đầu tiên là chạy thử `motor` ở profile mode trên điện thoại Android thật. |
| Giai đoạn 5. Phần còn lại | BLOCKED | Chỉ làm khi có app thật cần; người dùng quyết mục nào. |

### Kiểm cuối

| Lệnh | Trạng thái | Lý do và bằng chứng |
|---|---|---|
| `flutter analyze` | Đạt sau M5 (2026-12-26) | Sạch ở gốc và `example/` trên VM Linux Flutter 3.50.4 / Dart 3.14.4: E18. |
| `flutter test` | Đạt sau M5 (2026-12-26) | 302 test ở gốc (+92 test M5), 16 test ở `example/` (318/318 pass): E18. |

**E13. Milestone M0 trên VM Linux** (2026-12-25, nhánh `feat/milestones`):

- Nâng Flutter trên VM từ `3.50.0` lên `3.50.4` (Dart `3.14.4`, revision `fd84ba6db8`).
- `flutter pub get` (gốc & `example/`): exit 0 (`material_ui 1.14.0`, `cupertino_ui 1.1.8`, `motor 2.0.0`).
- `dart format --set-exit-if-changed .` (gốc & `example/`): 0 file đổi.
- `flutter analyze` (gốc & `example/`): No issues found!
- Guardrails (`package:flutter/material.dart`, `cupertino.dart`, `dart:io` trong `lib/`, `// ignore:`): sạch.
- `flutter test` (gốc): 38/38 passed; `(cd example && flutter test)`: 15/15 passed.
- Chưa kiểm chứng trên VM: chạy trên điện thoại Android thật (1.X), profile mode và iOS.

**E14. Milestone M1 (`lib/src/utils/`) qua đủ cổng kiểm** (2026-12-25, nhánh `feat/milestones`):

- Đã thêm `num_x.dart`, `date_time_x.dart`, `string_x.dart`, `context_x.dart`, export tại `lib/flutter_kit.dart`, kèm 4 file test (19 test case) trong `test/src/utils/`.
- `dart format --set-exit-if-changed .` (gốc & `example/`): 0 file đổi.
- `flutter analyze` (gốc & `example/`): No issues found!
- Guardrails (`package:flutter/material.dart`, `cupertino.dart`, `dart:io` trong `lib/`, `// ignore:`, không import nội bộ trong `lib/src/utils/`): sạch.
- `flutter test` (gốc): 57/57 passed; `(cd example && flutter test)`: 15/15 passed (tổng 72/72 pass).
- Đã tick 5/5 mục Helper trong `docs/SCOPE.md` và M1 trong `docs/MILESTONES.md`.

**E15. Milestone M2 (UI Phản hồi & `KitButton`) qua đủ cổng kiểm** (2026-12-26, nhánh `feat/milestones`):

- Đã sửa lỗi fetch nhánh đơn trong prompt lịch tự động (`+refs/heads/feat/milestones:refs/remotes/origin/feat/milestones`) sau khi phát hiện phiên sáng không đồng bộ được `origin/feat/milestones`.
- Đã thêm 7 widget (`KitButton`, `KitBottomSheet`, `KitDialog`, `KitSnackbar`, `KitEmptyState`, `KitErrorState`, `KitOfflineBanner`), 7 file `*_preview.dart` dùng `KitPreview`, 7 trang gallery đăng ký trong `gallery_page.dart`, và 7 file widget test (+50 test ở gốc, +1 smoke test mở đủ 7 trang ở `320×568` + chữ `2.0x` trong `example/`).
- 2 lỗi thực tế test bắt được và đã sửa ở nguyên nhân gốc: (1) `KitOfflineBanner` bỏ bọc `AnimatedSize` khi `context.durations.fast == Duration.zero` để tránh `RenderAnimatedSize` tự gọi `markNeedsLayout` trong `performLayout`; (2) `KitBottomSheet` đưa cả tiêu đề vào `SingleChildScrollView` để tiêu đề dài ở chữ `2.0x` trên `320×568` không tràn 144 px.
- `dart format --set-exit-if-changed .` (gốc & `example/`): 0 file đổi.
- `flutter analyze` (gốc & `example/`): No issues found!
- Guardrails (`package:flutter/material.dart`, `cupertino.dart`, `dart:io` trong `lib/`, `// ignore:` ở file viết tay, không export `*_preview.dart`): sạch.
- `flutter test` (gốc): 107/107 passed; `(cd example && flutter test)`: 16/16 passed (tổng 123/123 pass).
- Chưa kiểm chứng trên VM: điện thoại Android thật, profile mode và iOS.

**E16. Milestone M3 (Input cơ bản & Form chuẩn) qua đủ cổng kiểm** (2026-12-26, nhánh `feat/milestones`):

- Đã thêm 6 widget (`KitTextField`, `KitTextArea`, `KitPasswordField`, `KitSearchField`, `KitQuantityStepper`, `KitRating`), 6 file `*_preview.dart` dùng `KitPreview`, 6 trang gallery đăng ký trong `gallery_page.dart`, và 6 file widget test (+51 test ở gốc, mở rộng smoke test `gallery_page_test.dart` kiểm đủ 13 trang M2–M3 ở `320×568` + chữ `2.0x`).
- Lỗi test bắt được và đã sửa ở nguyên nhân gốc: `IconButton` mặc định `40×40` trên runner Linux; đã đặt `constraints: const BoxConstraints(minWidth: kMinInteractiveDimension, minHeight: kMinInteractiveDimension)` trong `KitQuantityStepper` và `KitRating` để đảm bảo vùng chạm ≥48×48 dp trên mọi nền tảng.
- `dart format --set-exit-if-changed .` (gốc & `example/`): 0 file đổi.
- `flutter analyze` (gốc & `example/`): No issues found!
- Guardrails (`package:flutter/material.dart`, `cupertino.dart`, `dart:io` trong `lib/`, `// ignore:` ở file viết tay, không export `*_preview.dart`): sạch.
- `flutter test` (gốc): 158/158 passed; `(cd example && flutter test)`: 16/16 passed (tổng 174/174 pass).
- Tiếp theo: **M4** (Input nghiệp vụ VN & Picker, `model_tier: pro`). Hiện không có lịch tự động nào đang bật (`list_triggers` trống). Chưa kiểm chứng trên VM: điện thoại Android thật, profile mode và iOS.

**E17. Milestone M4 (Input nghiệp vụ VN & Bộ chọn) qua đủ cổng kiểm** (2026-12-26, nhánh `feat/milestones`):

- Định tuyến model theo độ phức tạp: subagent `pro` làm nhóm nghiệp vụ VN phức tạp (`KitMoneyField`, `KitPhoneField`, `KitOtpField`), subagent `flash` làm nhóm picker (`KitSelectSheet`, `KitDateField`).
- Đã thêm 5 nhóm widget (`KitMoneyField` + `KitVndInputFormatter`, `KitPhoneField` + `KitVnPhone`/`KitVnPhoneInputFormatter`, `KitOtpField`, `KitSelectField`/`showKitSelectSheet`/`showKitMultiSelectSheet`/`KitSelectOption`, `KitDateField`/`KitDateRangeField`), 5 file `*_preview.dart` dùng `KitPreview`, 5 trang gallery đăng ký trong `gallery_page.dart`, và 5 file test (+52 test ở gốc, mở rộng smoke test `gallery_page_test.dart` kiểm đủ 18 trang M2–M4 ở `320×568` + chữ `2.0x`).
- Rà `ponytail-review` bắt và sửa 2 điểm trước cổng kiểm cuối: (1) đặt `kMinInteractiveDimension` (48×48 dp) trên nút xoá `IconButton` của `KitDateField`/`KitDateRangeField`; (2) thay khởi tạo `TextEditingController` trong `Builder` bằng `_OtpPreviewHost` `StatefulWidget` có `dispose()` trong `kit_otp_field_preview.dart`.
- `dart format --set-exit-if-changed .` (gốc & `example/`): 0 file đổi.
- `flutter analyze` (gốc & `example/`): No issues found!
- Guardrails (`package:flutter/material.dart`, `cupertino.dart`, `dart:io` trong `lib/`, `// ignore:` ở file viết tay, không export `*_preview.dart`, không có `dynamic`/`!`/`Colors.`/`print(` trong code M4): sạch.
- `flutter test` (gốc): 210/210 passed; `(cd example && flutter test)`: 16/16 passed (tổng 226/226 pass).
- Tiếp theo: **M5** (10 widget Hiển thị & Điều hướng UI — `flash` chủ trì, `pro` subagent cho `KitChart`/`KitExpandableText`). Chưa kiểm chứng trên VM: điện thoại Android thật (1.X), profile mode, SMS OTP autofill / dán từ IME bàn phím native, và iOS.

**E18. Milestone M5 (Hiển thị & Điều hướng UI) qua đủ cổng kiểm** (2026-12-26, nhánh `feat/milestones`):

- Định tuyến model theo độ phức tạp (3 nhánh song song): 2 subagent `flash` làm nhóm hiển thị chuẩn (`KitCard`, `KitAvatar`, `KitBadge`, `KitChip`, `KitCarousel`) và nhóm điều hướng/timeline (`KitTimeline`, `KitBottomNav`, `KitOnboarding`); 1 subagent `pro` làm nhóm đo dòng & vẽ tuỳ biến (`KitExpandableText` với `TextPainter` + `TextScaler`, `KitChart` Line/Bar với `CustomPainter` + `KitChartScale`).
- Đã thêm 10 widget (40 file mới: 10 widget, 10 `*_preview.dart` dùng `KitPreview`, 10 trang gallery đăng ký trong `gallery_page.dart`, 10 file test với +92 test ở gốc; mở rộng smoke test `gallery_page_test.dart` kiểm đủ 28 trang M2–M5 ở `320×568` + chữ `2.0x`).
- 3 lỗi test bắt được ở lần chạy đầu và đã sửa tại nguyên nhân gốc: (1) `KitChip.input` giữ `onDeleted` khi `enabled: false` để `InputChip.isEnabled` hiển thị biểu tượng xoá dạng vô hiệu và khoá `onTap` đúng chuẩn Material 3; (2) `kit_chart_test.dart` thêm `pumpAndSettle()` sau khi đổi `KitTheme.dark()` để `AnimatedTheme` chạy xong trước khi kiểm `shouldRepaint`; (3) `kit_expandable_text_test.dart` bọc `SingleChildScrollView` trong kịch bản `320×568` + chữ `2.0x` để đoạn văn mở rộng cuộn hợp lệ.
- `dart format --set-exit-if-changed .` (gốc & `example/`): 0 file đổi.
- `flutter analyze` (gốc & `example/`): No issues found!
- Guardrails (`package:flutter/material.dart`, `cupertino.dart`, `dart:io` trong `lib/`, `// ignore:` ở file viết tay, không export `*_preview.dart`, không có `dynamic`/`!`/`Colors.`/`print(` hay rò rỉ controller trong preview M5): sạch.
- `flutter test` (gốc): 302/302 passed; `(cd example && flutter test)`: 16/16 passed (tổng 318/318 pass).
- Tiếp theo: **M6** (Nhóm List & Paging mẫu — `model_tier: pro`). Chưa kiểm chứng trên VM: điện thoại Android thật (1.X), profile mode và iOS.
