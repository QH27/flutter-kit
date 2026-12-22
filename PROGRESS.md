# Tiến độ

Cập nhật 2026-12-22. File này theo dõi từng mục của `docs/ROADMAP.md`. Tiếp tục sau gián đoạn thì đọc file này và `git diff` trước, không làm lại mục đã DONE.

- **Kế hoạch:** `docs/ROADMAP.md`, giai đoạn 1 đến 5. Giai đoạn 0 đã xong.
- **Lệnh kiểm cuối:** `flutter analyze` (typecheck) và `flutter test` (test), chạy ở gốc và trong `example/`, theo phần "xong" của `CLAUDE.md`. Yêu cầu gốc để trống tên lệnh nên lấy theo `CLAUDE.md`.
- **Trạng thái:** DONE là xong và có bằng chứng. BLOCKED là không làm tiếp được, kèm lý do và bằng chứng. TODO là chưa làm.

## Tóm tắt

### Đã xong

- Giai đoạn 0: commit `15deacf`, đã push lên `origin/main`.
- 1.9: `motor` 2.0.0 không import Material/Cupertino của SDK, đã đọc đủ 39/39 file ở tag `motor-v2.0.0`.
- `PROGRESS.md` và kết quả 1.9 đã commit lên `main` ngày 2026-12-22, chưa push.

### Đang làm

- Không có. Mọi mục còn lại là BLOCKED, chờ người dùng cài Flutter.

### Tiếp theo

- Chờ người dùng cài Flutter (1.1) và thêm Dart MCP (1.2). Sau đó làm 1.3 đến 1.12 theo thứ tự, rồi chạy lại phần kiểm cuối.

### Lỗi đang điều tra

- Không có.

## Bằng chứng dùng chung

**E1. Máy chưa có Flutter và Dart** (2026-12-22):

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

**E3. Lệnh kiểm cuối không chạy được** (2026-12-22, ở gốc repo):

```
== flutter analyze (ở gốc) ==
ERROR: The term 'flutter' is not recognized as the name of a cmdlet, function, script file, or operable program. Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
== flutter test (ở gốc) ==
ERROR: The term 'flutter' is not recognized as the name of a cmdlet, function, script file, or operable program. Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
example/ tồn tại: False | pubspec.yaml tồn tại: False
```

## Chi tiết

### Giai đoạn 1. Khởi tạo

| Mục | Việc | Trạng thái | Lý do và bằng chứng |
|---|---|---|---|
| 1.1 | Cài Flutter 3.50.x, tối thiểu 3.50.2 | BLOCKED | Người dùng tự cài (đã chốt 2026-12-22); agent không tự cài. Chưa cài: E1. |
| 1.2 | Thêm Dart MCP server | BLOCKED | Người dùng chạy `claude mcp add` trong terminal của họ. Cần Dart (E1) và lệnh `claude` (E2). `.mcp.json` chưa có. |
| 1.3 | `git status` sạch trước khi tạo project | BLOCKED | Phải kiểm ngay trước 1.4, mà 1.4 chờ 1.1. |
| 1.4 | `flutter create --template=package --project-name flutter_kit .` | BLOCKED | Cần Flutter: E1. |
| 1.5 | `flutter create --org com.example example`, thêm path dependency | BLOCKED | Cần Flutter (E1) và 1.4. |
| 1.6 | So `git diff` của `CLAUDE.md`, `docs/`, `.claude/skills/` | BLOCKED | Cần 1.4 và 1.5. |
| 1.7 | `dart fix --apply --code=migrate_design_widgets` | BLOCKED | Cần Dart (E1) và project từ 1.4, 1.5. |
| 1.8 | Thêm package, kiểm lại pub.dev ngay lúc thêm | BLOCKED | Cần Flutter (E1) và `pubspec.yaml` từ 1.4, 1.5. |
| 1.9 | Kiểm `motor` 2.0.0 không import `package:flutter/material.dart` hay `package:flutter/cupertino.dart` | DONE | Xem mục "Bằng chứng cho 1.9" bên dưới. |
| 1.10 | `analysis_options.yaml` với 3 cờ strict | BLOCKED | File do `flutter create` sinh ra ở 1.4 và 1.5. |
| 1.11 | Android `minSdk` tối thiểu 24 | BLOCKED | Cần `example/android/` từ 1.5. |
| 1.12 | `dart run skills@ get` | BLOCKED | Cần Dart (E1) và project. Chọn cài skill nào là quyết định của người dùng. |
| 1.X | Điều kiện "Xong khi" của giai đoạn 1 | BLOCKED | Cần 1.1 đến 1.12. |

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
| Giai đoạn 2. Nền | BLOCKED | Cần giai đoạn 1 xong (E1). Điều kiện xong còn cần `nest-kit` chạy ở máy; `nest-kit` nằm ngoài thư mục này. |
| Giai đoạn 3. Form và list | BLOCKED | Cần giai đoạn 2. |
| Giai đoạn 4. Animation | BLOCKED | Cần giai đoạn 3. Việc đầu tiên là chạy thử `motor` ở profile mode trên Android, cần Flutter (E1). |
| Giai đoạn 5. Phần còn lại | BLOCKED | Chỉ làm khi có app thật cần; người dùng quyết mục nào. |

### Kiểm cuối

| Lệnh | Trạng thái | Lý do và bằng chứng |
|---|---|---|
| `flutter analyze` | BLOCKED | Không chạy được vì máy chưa có Flutter: E3. Chưa có `pubspec.yaml` và `example/`. |
| `flutter test` | BLOCKED | Không chạy được vì máy chưa có Flutter: E3. Chưa có `pubspec.yaml` và `example/`. |
