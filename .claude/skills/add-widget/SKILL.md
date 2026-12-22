---
name: add-widget
description: Thêm hoặc sửa một widget dùng chung trong lib/src/widgets/ của flutter-kit, kèm export, Widget Preview, trang gallery và widget test. Dùng khi tạo widget mới, hoặc đổi API hay giao diện của một widget có sẵn trong lib/src/widgets/ (input, display, feedback, list, navigation).
---

# Thêm hoặc sửa widget trong `lib/src/widgets/`

Đọc trước: `CLAUDE.md`, mục 2, 3, 5, 6 của `docs/ARCHITECTURE.md`. Animation thì dùng skill `add-animation`.

## Các bước

1. **Xem `docs/SCOPE.md`.** Tìm mục tương ứng và đường dẫn dự kiến. Mục không có trong SCOPE thì hỏi trước khi làm.
2. **Kiểm `material_ui` đã có widget đó chưa.** Đọc API docs của đúng phiên bản `material_ui` và `cupertino_ui` trong `pubspec.lock`. Có sẵn thì chỉ bọc theme, không viết lại.
3. **Ghép từ widget có sẵn.** Chỉ tự vẽ bằng `CustomPainter` hay `RenderObject` khi không ghép được, và nói lý do trong báo cáo.
4. **Viết widget** ở `lib/src/widgets/<nhóm>/kit_<tên>.dart`:
   - Class `Kit<Tên>`, có `const` constructor khi có thể, có dartdoc ngắn nói widget làm gì.
   - Chỉ import `package:material_ui/material_ui.dart`, `package:cupertino_ui/cupertino_ui.dart`, `package:flutter/widgets.dart` và file trong `lib/src/`. Không import Riverpod, `dio`, `go_router`, plugin native.
   - Chuỗi hiển thị, nhãn semantics và callback nhận qua tham số.
   - Màu, chữ, khoảng cách, bo góc, thời lượng lấy từ theme qua getter trong `lib/src/theme/theme_context.dart`. Không viết số hay màu cứng.
   - Tham số bắt buộc thì `required`, không gán giá trị mặc định chỉ để widget "chạy được".
5. **Lấy giá trị từ theme.** Token cần dùng chưa có thì thêm vào `lib/src/theme/kit_tokens.dart` cho cả sáng và tối, không đặt hằng số trong file widget.
6. **Export** trong `lib/flutter_kit.dart`: thêm `export 'src/widgets/<nhóm>/kit_<tên>.dart';`. Không export file `*_preview.dart`.
7. **Widget Preview** ở `lib/src/widgets/<nhóm>/kit_<tên>_preview.dart`, theo skill `flutter-add-widget-preview` với các điểm khác trong `docs/SKILLS.md`:
   - Dùng lớp `Preview` chung ở `lib/src/theme/kit_preview.dart` để bọc theme sáng và tối.
   - Có ít nhất một preview với `textScaleFactor: 2.0`.
   - Mỗi trạng thái ở bước 8 có một preview.
8. **Trang gallery** ở `example/lib/gallery/<nhóm>/kit_<tên>_page.dart`, dùng khung `example/lib/gallery/gallery_scaffold.dart` và thêm vào danh sách trong `example/lib/gallery/gallery_page.dart`. Trang hiện đủ trạng thái áp dụng được: mặc định, disabled, loading, lỗi, rỗng.
9. **Widget test** ở `test/src/widgets/<nhóm>/kit_<tên>_test.dart`, theo skill `flutter-add-widget-test`:
   - Bọc bằng `MaterialApp(theme: KitTheme.light())`; widget đổi theo theme thì test thêm `KitTheme.dark()`.
   - Test từng trạng thái và từng tương tác (chạm, nhập, cuộn).
   - Test không tràn ở màn hình nhỏ: đặt `tester.view.physicalSize` và `tester.view.devicePixelRatio` cho màn hình 320 × 568, `addTearDown(tester.view.reset)`.
   - Test không tràn khi chữ phóng to: bọc `MediaQuery` với `textScaler: TextScaler.linear(2.0)`.
   - Widget có ô nhập thì test khi bàn phím mở: đặt `tester.view.viewInsets` với phần dưới khoảng 300 px.
   - Kiểm API của `tester.view` trong `flutter_test` đang cài trước khi dùng.
   - Tràn layout làm test ném lỗi. Gặp lỗi thì làm theo `debug-with-evidence`, rồi tham khảo `flutter-fix-layout-issues`.
10. **Chạy kiểm tra** ở gốc và trong `example/`: `dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test`.
11. **Tick** mục trong `docs/SCOPE.md`.

## Xong khi

- Gallery có đủ trạng thái mặc định, disabled, loading, lỗi, rỗng nếu áp dụng.
- Widget không tràn ở màn hình nhỏ, khi chữ phóng to và khi bàn phím mở; có test cho cả ba trường hợp.
- Widget được export trong `lib/flutter_kit.dart`, có Widget Preview, có widget test.
- `dart format`, `flutter analyze`, `flutter test` sạch ở gốc và trong `example/`.
- Mục tương ứng đã tick trong `docs/SCOPE.md`.

## Báo cáo

Liệt kê file đã tạo hoặc sửa, trạng thái nào có trong gallery, test nào đã thêm, và phần chưa kiểm chứng (ví dụ iOS, thiết bị thật).
