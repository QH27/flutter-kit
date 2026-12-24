---
name: add-animation
description: Thêm chuyển động hoặc widget animation trong lib/src/motion/ của flutter-kit, chọn đúng công cụ theo bảng animation, lấy thời lượng và spring từ theme, xử lý giảm chuyển động, kèm demo có nút chạy lại. Dùng khi thêm hay sửa hiệu ứng, page transition, spring, shimmer hoặc bất kỳ widget nào trong lib/src/motion/.
---

# Thêm chuyển động trong `lib/src/motion/`

Đọc trước: `CLAUDE.md`, mục 6 và 9 của `docs/ARCHITECTURE.md`, mục tương ứng trong nhóm Animation của `docs/SCOPE.md`.

## Các bước

1. **Chọn công cụ theo bảng animation** (mục 9 của `docs/ARCHITECTURE.md`). Mỗi loại đúng một công cụ:

   | Loại | Công cụ |
   |---|---|
   | Đổi giá trị đơn giản theo state | `AnimatedContainer`, `AnimatedSwitcher`, `TweenAnimationBuilder` |
   | Chuyển trang, phần tử dùng chung | `Hero` và page transition của `go_router` |
   | Kéo thả, sheet, nhấn co giãn, thứ cần cảm giác vật lý | `motor` |
   | Minh họa phức tạp do designer làm | Lottie |
   | Hiệu ứng lặp liên tục như shimmer | `AnimationController` với `repeat()` |

   Loại không khớp dòng nào thì hỏi trước. Lottie chưa được thêm vào repo, cần thì hỏi trước.
2. **Viết widget** ở `lib/src/motion/kit_<tên>.dart`: class `Kit<Tên>`, `const` constructor khi có thể, dartdoc ngắn. Không import `go_router`. Page transition chỉ cung cấp `transitionsBuilder` thuần Flutter; `example/lib/core/router/app_router.dart` gắn nó vào `CustomTransitionPage`.
3. **Thời lượng và spring lấy từ theme** qua getter trong `lib/src/theme/theme_context.dart`. Không viết cứng `Duration`, đường cong hay hệ số spring trong widget. Cần giá trị mới thì thêm token vào `lib/src/theme/kit_tokens.dart`.
4. **`motor`:** đọc API docs của đúng phiên bản trong `pubspec.lock`, vì 2.0.0 đổi nhiều so với 1.x. Spring lấy từ token, token chứa các `Motion` của `motor`.
5. **Dispose controller:**
   - `AnimationController` và controller của `motor` tạo trong `initState`, gọi `dispose()` trong `dispose`.
   - `vsync` lấy từ `SingleTickerProviderStateMixin` hoặc `TickerProviderStateMixin`.
   - Field controller khai báo `late final` và gán trong `initState`.
6. **Xử lý giảm chuyển động:**
   - Getter thời lượng và spring đã trả `Duration.zero` và `Motion.instant` khi `MediaQuery.disableAnimationsOf(context)` là `true`.
   - Animation một lần thì nhảy thẳng tới trạng thái cuối.
   - Animation lặp (shimmer) phải dừng controller và hiện trạng thái tĩnh. Đọc `MediaQuery.disableAnimationsOf(context)` trong `didChangeDependencies` để bắt cả lúc người dùng đổi cài đặt.
   - Ghi hành vi giảm chuyển động trong dartdoc của widget.
7. **Preview** ở `lib/src/motion/kit_<tên>_preview.dart`, theo skill `flutter-add-widget-preview`.
8. **Demo** ở `example/lib/gallery/motion/kit_<tên>_page.dart`, thêm vào `example/lib/gallery/gallery_page.dart`:
   - Có nút chạy lại. Đổi `Key` của widget để dựng lại từ đầu.
   - Dùng công tắc giảm chuyển động của `example/lib/gallery/gallery_scaffold.dart` để xem cả hai hành vi.
9. **Test** ở `test/src/motion/kit_<tên>_test.dart`:
   - Trạng thái đầu, trạng thái cuối sau `pumpAndSettle`.
   - Khi `MediaQuery` có `disableAnimations: true`: animation một lần ở ngay trạng thái cuối sau một `pump`; animation lặp không lên lịch frame mới.
   - Widget lặp vô hạn thì dùng `pump(duration)`, không dùng `pumpAndSettle` vì sẽ hết giờ chờ.
   - Có test widget bị gỡ khỏi cây khi đang chạy mà không ném lỗi.
10. **Đo ở profile mode:** `cd example; flutter run --profile` trên điện thoại Android thật (profile mode không chạy trên emulator), mở DevTools Performance, chạy demo vài lần.
11. **Chạy kiểm tra** ở gốc và trong `example/`: `dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test`. Rồi tick mục trong `docs/SCOPE.md`.

## Xong khi

- Mượt ở profile mode trên Android: DevTools Performance không có frame nào vượt 16 ms khi chạy demo.
- Có hành vi giảm chuyển động rõ ràng, ghi trong dartdoc và có test.
- Demo trong gallery có nút chạy lại.
- Controller được dispose; test gỡ widget khi đang chạy không ném lỗi.
- `dart format`, `flutter analyze`, `flutter test` sạch và mục đã tick trong `docs/SCOPE.md`.

## Báo cáo

Ghi công cụ đã chọn và lý do theo bảng, hành vi khi giảm chuyển động, kết quả đo profile (thiết bị, có frame jank không), và phần chưa kiểm chứng (iOS).
