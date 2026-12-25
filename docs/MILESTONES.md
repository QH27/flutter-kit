# Kế hoạch Milestone `flutter-kit`

Cập nhật 2026-12-25. Đây là nguồn chân lý cho các phiên làm việc thủ công và tự động trên nhánh `feat/milestones`.

- **Mục tiêu:** Xây dựng thư viện widget UI, helper và animation mẫu trong `lib/` (dùng qua git dependency hoặc copy trực tiếp) kèm gallery xem thử và logic mẫu trong `example/`.
- **Phạm vi tự động đã duyệt:** `M0` → `M7` (toàn bộ Helper, UI Feedback, Input, Display, Navigation UI, List/Paging và Animation thuần, không cần `nest-kit` và không thêm package ngoài stack).
- **Dừng chờ người dùng quyết:** `M8` (cần schema `user` và backend `nest-kit`) và `M9` (cần duyệt từng package ngoài stack theo quy tắc trong `CLAUDE.md`).

## 1. Bảng trạng thái & định tuyến Model/Effort

Theo `.agents/rules/model-effort-routing.md`, mỗi phiên tự động chọn đúng **1 milestone chưa xong (`[ ]`) tiếp theo** theo thứ tự, sau khi xong và pass 100% Gate mới tick `[x]` và cập nhật `model_tier` cho milestone kế tiếp.

| Xong | ID | Nội dung chính | Số mục SCOPE | `model_tier` | Effort |
|---|---|---|---:|---|---|
| [x] | **M0** | Chuẩn hóa Flutter VM (`>=3.50.2`, Dart `>=3.14.2`), `pub get`, xác nhận baseline 53/53 test xanh | 0 (nền) | `flash` | Thấp–TB |
| [x] | **M1** | Helper thuần (`lib/src/utils/`): `num_x`, `date_time_x`, `string_x`, `context_x` | 5 | `flash` | Trung bình |
| [ ] | **M2** | UI Phản hồi & Button cốt lõi: `KitButton`, `KitBottomSheet`, `KitDialog`, `KitSnackbar`, `KitEmptyState`, `KitErrorState`, `KitOfflineBanner` | 7 | `flash` | Trung bình |
| [ ] | **M3** | Input cơ bản & Form chuẩn: `KitTextField`, `KitTextArea`, `KitPasswordField`, `KitSearchField`, `KitQuantityStepper`, `KitRating` | 6 | `flash` | Trung bình |
| [ ] | **M4** | Input nghiệp vụ VN & Picker: `KitMoneyField`, `KitPhoneField`, `KitOtpField`, `KitSelectSheet`, `KitDateField` | 5 | `pro` | Cao |
| [ ] | **M5** | Hiển thị & Điều hướng UI: `KitCard`, `KitAvatar`, `KitBadge`, `KitChip`, `KitCarousel`, `KitExpandableText`, `KitTimeline`, `KitChart`, `KitBottomNav`, `KitOnboarding` | 10 | `flash` (`pro` subagent cho `KitChart`/`KitExpandableText`) | Trung bình → Cao cục bộ |
| [ ] | **M6** | Nhóm List & Paging mẫu: `KitRefresh`, `KitPagedList`, `KitSwipeAction`, `KitReorderableList`, `KitStickyHeader`, `KitCollapsingHeader` + `CursorPage` & demo paging trong `example/` | 7 | `pro` | Cao |
| [ ] | **M7** | Animation, Motion & Skeleton: `KitPressable`, `KitSpringSheet` (`motor` 2.0), `KitShimmer`, `KitSkeleton`, `KitStaggerList`, `KitPageTransitions`, `KitAnimatedNumber`, `KitFlipCard`, `KitSuccessCheck`, `Hero` demo | 10 | `pro` | Cao |
| [ ] | **M8** | *(Chờ duyệt / `nest-kit`)* Core API (`env`, `dio`, `ApiException`, `AuthInterceptor`, `TokenStorage`), `GoRouter` + Nested nav + Route guard, feature `auth` + `SplashScreen` | 5 | `pro` | Cao |
| [ ] | **M9** | *(Chờ duyệt package ngoài stack)* Chọn & crop ảnh, `KitCachedImage`, Connectivity, Push & Deep link, Sinh trắc học, Cache offline, Xin quyền | 7 | `pro` | Cao |

*(Ghi chú: 1 mục còn lại trong 62 mục `docs/SCOPE.md` là Đa ngôn ngữ đã hoàn thành `[x]` ở Giai đoạn 2.3.)*

## 2. Cổng kiểm thử bắt buộc (Hard Gate) cuối mỗi Milestone

Chỉ được commit/push lên `feat/milestones` và tick `[x]` khi **100% tiêu chí** sau đều xanh (chạy mới hoàn toàn, không dùng kết quả cũ):

1. `dart format --set-exit-if-changed .` (gốc) và `(cd example && dart format --set-exit-if-changed .)` → 0 file đổi.
2. `flutter analyze` (gốc) và `(cd example && flutter analyze)` → 0 issue.
3. Không có import `package:flutter/material.dart` hay `package:flutter/cupertino.dart` trong `lib/`, `test/`, `example/lib/`, `example/test/`; không có `dart:io`, `flutter_riverpod`, `dio`, `go_router`, `freezed` trong `lib/`; không có `!`, `dynamic`, `// ignore:` trong code viết tay.
4. `flutter test` (gốc) và `(cd example && flutter test)` → **100% pass toàn bộ test cũ + mới**:
   - Đủ trạng thái áp dụng: mặc định, disabled, loading, lỗi, rỗng.
   - Đổi theme sáng/tối (`KitTheme.light()` / `KitTheme.dark()`).
   - Không tràn layout trên màn hình nhỏ (`320 × 568`), chữ phóng to (`TextScaler.linear(2.0)`), và bàn phím mở (`viewInsets.bottom = 300`) cho widget có ô nhập.
   - Animation kiểm cả `disableAnimations: true` lẫn `reduceMotion: true` (`context.reduceMotion`) và test gỡ widget khi đang chạy không ném lỗi (`dispose` sạch).
5. Mọi widget/motion/helper mới trong `lib/` đã export tại `lib/flutter_kit.dart` (không export `*_preview.dart`), có `*_preview.dart` dùng `KitPreview` (với widget/motion), có trang gallery trong `example/lib/gallery/` gắn vào `gallery_page.dart` (motion có nút chạy lại).
6. Đã rà bằng `ponytail-review`, tick `[x]` trong `docs/SCOPE.md`, tick `[x]` trong bảng mục 1 file này, và ghi bằng chứng kiểm chứng mới vào `PROGRESS.md`.

**Nếu có bất kỳ check nào fail:** Dừng lại, dùng `debug-with-evidence` tìm nguyên nhân gốc, sửa tối thiểu và chạy lại **toàn bộ** cổng kiểm từ bước 1 cho tới khi pass 100%. Tuyệt đối không commit code lỗi.

## 3. Chi tiết hạng mục & trọng tâm test từng Milestone

### M0 — Chuẩn hóa VM & Baseline Test
- Nâng Flutter trên VM từ `3.50.0` lên stable `>=3.50.2` (Dart `>=3.14.2`) để khớp `pubspec.yaml`.
- Chạy `flutter pub get` ở gốc và `example/`.
- Xác nhận baseline pass 100% (`dart format`, `flutter analyze`, `flutter test`: 38 test gốc + 15 test `example/`).

### M1 — Helper thuần (`lib/src/utils/`)
- `lib/src/utils/num_x.dart`: định dạng tiền VND (`150000` → `150.000 ₫`, số 0, số âm, số lớn).
- `lib/src/utils/date_time_x.dart`: đầu/cuối ngày, tuần (thứ Hai), tháng, `isSameDay`; thời gian tương đối tiếng Việt và tiếng Anh theo `Locale` truyền vào.
- `lib/src/utils/string_x.dart`: bỏ dấu tiếng Việt (kể cả `đ`/`Đ`, NFD/NFC) phục vụ tìm kiếm không dấu.
- `lib/src/utils/context_x.dart`: lối tắt kích thước màn hình & breakpoint theo `KitBreakpoints`.
- Export trong `lib/flutter_kit.dart`, viết unit test đầy đủ tại `test/src/utils/`.

### M2 — UI Phản hồi & Button cốt lõi
- `lib/src/widgets/display/kit_button.dart`: giữ nguyên kích thước khi `isLoading`, chặn bấm khi loading/disabled.
- `lib/src/widgets/feedback/kit_bottom_sheet.dart`: `showKitBottomSheet`, có thanh kéo, tránh bị bàn phím che.
- `lib/src/widgets/feedback/kit_dialog.dart`: dialog xác nhận và thông báo.
- `lib/src/widgets/feedback/kit_snackbar.dart`: `SnackBar` kiểu success/error/info lấy màu từ `KitColors` & `ColorScheme`.
- `lib/src/widgets/feedback/kit_empty_state.dart`: icon, tiêu đề, mô tả, nút hành động tùy chọn.
- `lib/src/widgets/feedback/kit_error_state.dart`: thông báo lỗi và nút thử lại do người dùng bấm.
- `lib/src/widgets/feedback/kit_offline_banner.dart`: banner thuần nhận cờ `isOffline`, tôn trọng `reduceMotion`.

### M3 — Input cơ bản & Form chuẩn
- `lib/src/widgets/input/kit_text_field.dart`: bọc `TextFormField`/`TextField`, nhãn, hint, helper, error, clear tùy chọn.
- `lib/src/widgets/input/kit_text_area.dart`: nhiều dòng với `maxLength` đếm ký tự.
- `lib/src/widgets/input/kit_password_field.dart`: ẩn/hiện mật khẩu kèm semantics rõ.
- `lib/src/widgets/input/kit_search_field.dart`: bọc `SearchBar` của `material_ui`, xóa nhanh, debounce dispose sạch.
- `lib/src/widgets/input/kit_quantity_stepper.dart`: giảm/số/tăng, chặn biên `min`/`max`, touch target ≥48dp.
- `lib/src/widgets/input/kit_rating.dart`: hàng sao tương tác và chế độ chỉ xem, semantics đọc điểm.

### M4 — Input nghiệp vụ VN & Bộ chọn
- `lib/src/widgets/input/kit_money_field.dart`: `TextInputFormatter` chia nghìn, trả `int` đồng; test nhập/dán/xóa giữa chuỗi/số 0 đầu/trần số.
- `lib/src/widgets/input/kit_phone_field.dart`: formatter & validator đầu số VN (`03/05/07/08/09`), chuẩn hóa khi dán `+84`/`84`.
- `lib/src/widgets/input/kit_otp_field.dart`: `n` ô, tự nhảy ô, xóa lùi, dán cả chuỗi, `AutofillHints.oneTimeCode`.
- `lib/src/widgets/input/kit_select_sheet.dart`: chọn đơn/đa trong `KitBottomSheet`, tìm không dấu bằng `string_x.dart`, trạng thái rỗng.
- `lib/src/widgets/input/kit_date_field.dart`: bọc `showDatePicker` và `showDateRangePicker`, giới hạn `firstDate`/`lastDate`.

### M5 — Hiển thị & Điều hướng UI
- `lib/src/widgets/display/kit_card.dart`, `kit_avatar.dart`, `kit_badge.dart`, `kit_chip.dart`, `kit_carousel.dart`, `kit_timeline.dart`.
- `lib/src/widgets/display/kit_expandable_text.dart`: đo dòng bằng `TextPainter` đúng cả ở `TextScaler.linear(2.0)`.
- `lib/src/widgets/display/kit_chart.dart`: Line và Bar bằng `CustomPainter`, chịu được dữ liệu rỗng / 1 điểm / toàn 0.
- `lib/src/widgets/navigation/kit_bottom_nav.dart`, `kit_onboarding.dart`.

### M6 — Nhóm List & Paging mẫu
- `lib/src/widgets/list/kit_refresh.dart`, `kit_paged_list.dart`, `kit_swipe_action.dart`, `kit_reorderable_list.dart`, `kit_sticky_header.dart`, `kit_collapsing_header.dart`.
- `example/lib/core/api/cursor_page.dart` + trang demo paging dùng `KitPagedList` và Riverpod Notifier giả lập cursor.
- Test bắt buộc cho `KitPagedList`: cuộn cuối gọi `onLoadMore` đúng 1 lần khi đang tải; lỗi trang sau hiện lỗi cuối danh sách + retry; `hasMore == false` không gọi thêm.

### M7 — Animation, Motion & Skeleton
- `motor` 2.0: `lib/src/motion/kit_pressable.dart`, `kit_spring_sheet.dart` (ghi chú phần đo profile mode <16ms/frame trên điện thoại Android thật là *chưa kiểm chứng* trên VM).
- Lặp: `lib/src/motion/kit_shimmer.dart` + `lib/src/widgets/feedback/kit_skeleton.dart`.
- Implicit & custom: `lib/src/motion/kit_stagger_list.dart`, `kit_page_transitions.dart` (thuần Flutter, không import `go_router`), `kit_animated_number.dart`, `kit_flip_card.dart`, `kit_success_check.dart`, và `example/lib/gallery/motion/hero_page.dart`.

## 4. Quyền chạy tự động đã duyệt trên nhánh `feat/milestones`

- **Được phép tự làm (chỉ trên `feat/milestones`):** chuyển qua các milestone `M0` → `M7` sau khi milestone trước pass 100% Gate; chạy `flutter upgrade` trên VM ở `M0`, `flutter pub get`, `dart run build_runner build`; cập nhật `model_tier` của trigger cho milestone kế tiếp; `git commit` và `git push origin feat/milestones` chỉ khi 100% Gate xanh.
- **Nghiêm cấm:** commit/push lên `main`, sửa `.claude/settings.json`, đọc/ghi `.env`, thêm package ngoài stack chưa được duyệt, tự bắt đầu `M8`/`M9`, hoặc commit code fail test/analyze.
