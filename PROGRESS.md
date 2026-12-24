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
- 1.9: `motor` 2.0.0 không import Material/Cupertino của SDK, đã đọc đủ 39/39 file ở tag `motor-v2.0.0`.
- `PROGRESS.md` và kết quả 1.9 đã commit lên `main` ngày 2026-12-22, chưa push.

### Đang làm

- Nối điện thoại Android, cần cho `flutter run` (1.X): người dùng bật USB debugging và cắm cáp. Sau đó agent kiểm bằng `flutter devices`.

### Tiếp theo

- 1.2: người dùng thêm Dart MCP.
- 1.3 đến 1.12 theo thứ tự, khi người dùng đồng ý bắt đầu. Các mục này không cần điện thoại. Sau đó chạy phần kiểm cuối.

### Lỗi đang điều tra

- Không có.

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

**E3. Lệnh kiểm cuối không chạy được** (2026-12-22, ở gốc repo). Từ 2026-12-23 đã có Flutter (E4), nhưng chưa có project nên chưa chạy lại.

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

Chưa kiểm chứng: build app Android, vì chưa có project; chạy trên điện thoại, vì chưa cắm điện thoại.

## Chi tiết

### Giai đoạn 1. Khởi tạo

| Mục | Việc | Trạng thái | Lý do và bằng chứng |
|---|---|---|---|
| 1.1 | Cài Flutter 3.50.x, tối thiểu 3.50.2 | DONE | Flutter 3.50.4, Dart 3.14.4: E4. |
| 1.2 | Thêm Dart MCP server | BLOCKED | Người dùng chạy `claude mcp add` trong terminal của họ, vì shell của agent không có lệnh `claude` (E2). `.mcp.json` chưa có. |
| 1.3 | `git status` sạch trước khi tạo project | TODO | Kiểm ngay trước 1.4. |
| 1.4 | `flutter create --template=package --project-name flutter_kit .` | TODO | Làm khi người dùng đồng ý bắt đầu. |
| 1.5 | `flutter create --org com.example --platforms android,ios example`, thêm path dependency | TODO | Cần 1.4. |
| 1.6 | So `git diff` của `CLAUDE.md`, `docs/`, `.claude/skills/` | TODO | Cần 1.4 và 1.5. |
| 1.7 | `dart fix --apply --code=migrate_design_widgets` | TODO | Cần project từ 1.4 và 1.5. |
| 1.8 | Thêm package, kiểm lại pub.dev ngay lúc thêm | TODO | Cần `pubspec.yaml` từ 1.4 và 1.5. |
| 1.9 | Kiểm `motor` 2.0.0 không import `package:flutter/material.dart` hay `package:flutter/cupertino.dart` | DONE | Xem mục "Bằng chứng cho 1.9" bên dưới. |
| 1.10 | `analysis_options.yaml` với 3 cờ strict | TODO | File do `flutter create` sinh ra ở 1.4 và 1.5. |
| 1.11 | Android `minSdk` tối thiểu 24 | TODO | Cần `example/android/` từ 1.5. |
| 1.12 | `dart run skills@ get` | TODO | Cần project. Chọn cài skill nào là quyết định của người dùng. |
| 1.X | Điều kiện "Xong khi" của giai đoạn 1 | TODO | Cần 1.2 đến 1.12, và điện thoại Android đã cắm (đang chờ người dùng). Android SDK đã đạt: E5. |

**Bằng chứng cho 1.9** (2026-12-22):

- Ref: tag `motor-v2.0.0` trong repo GitHub `whynotmake-it/rivership`, commit `ab59ed06486f3d5cd90b2f13bd20833e6a2cb90c`. `packages/motor/pubspec.yaml` ở tag này ghi `version: 2.0.0`; dependencies là `clock`, `fixed_ticker`, `flutter` (SDK), `meta`.
- Đọc 39/39 file `.dart` trong `packages/motor/lib/`, không file nào lỗi khi tải.
- Toàn bộ import và export dạng `package:flutter/` chỉ gồm `animation.dart`, `foundation.dart`, `gestures.dart`, `physics.dart`, `rendering.dart`, `scheduler.dart`, `widgets.dart`.
- Không file nào import hay export `package:flutter/material.dart`, `package:flutter/cupertino.dart`, `package:material_ui` hay `package:cupertino_ui`.
- Giới hạn: ba file `src/motion.dart`, `src/controllers/track_controller.dart` và `src/simulations/step_playback.dart` bị cắt phần cuối khi đọc. Phần đầu file, nơi Dart bắt buộc đặt mọi import và export, vẫn đọc nguyên văn.
- Mục này không chứng minh `motor` chạy đúng trên Flutter 3.50. Phần đó vẫn là việc đầu tiên của giai đoạn 4.

### Giai đoạn 2 đến 5

| Mục | Trạng thái | Lý do và bằng chứng |
|---|---|---|
| Giai đoạn 2. Nền | TODO | Cần giai đoạn 1 xong và được duyệt. Điều kiện xong còn cần `nest-kit` chạy ở máy; `nest-kit` nằm ngoài thư mục này. |
| Giai đoạn 3. Form và list | TODO | Cần giai đoạn 2. |
| Giai đoạn 4. Animation | TODO | Cần giai đoạn 3. Việc đầu tiên là chạy thử `motor` ở profile mode trên điện thoại Android thật. |
| Giai đoạn 5. Phần còn lại | BLOCKED | Chỉ làm khi có app thật cần; người dùng quyết mục nào. |

### Kiểm cuối

| Lệnh | Trạng thái | Lý do và bằng chứng |
|---|---|---|
| `flutter analyze` | TODO | Chưa có project (1.4, 1.5). Lần chạy ngày 2026-12-22 lỗi vì chưa có Flutter: E3. |
| `flutter test` | TODO | Chưa có project (1.4, 1.5). Lần chạy ngày 2026-12-22 lỗi vì chưa có Flutter: E3. |
