# Phạm vi

Danh mục lấy từ Phụ lục A của yêu cầu ban đầu. Làm xong một mục thì đổi `[ ]` thành `[x]`, sau khi đạt điều kiện "xong" trong `CLAUDE.md`. Muốn thêm mục ngoài danh sách thì hỏi trước.

Cột **Nguồn**:

- **có sẵn**: Flutter, `material_ui` hoặc `cupertino_ui` đã có widget hay API đó. Repo chỉ bọc theme, viết dartdoc và làm trang gallery.
- **ghép lại**: ghép từ nhiều widget hoặc package có sẵn.
- **tự viết**: viết mới.

Ghi chú "cần package ngoài stack" nghĩa là phải chọn package, kiểm theo quy tắc trong `CLAUDE.md` và hỏi trước khi thêm.

## Input

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [x] | Text field | `lib/src/widgets/input/kit_text_field.dart` | có sẵn | Bọc `TextField`; nhãn, helper, lỗi theo theme. |
| [x] | Textarea có đếm chữ | `lib/src/widgets/input/kit_text_area.dart` | có sẵn | `TextField` nhiều dòng với `maxLength`. |
| [x] | Password | `lib/src/widgets/input/kit_password_field.dart` | ghép lại | `TextField` và nút ẩn/hiện. |
| [x] | Tiền VND | `lib/src/widgets/input/kit_money_field.dart` | tự viết | `TextInputFormatter` chia nghìn. Giá trị ra là số nguyên đồng, khớp `amount` trong contract. |
| [x] | Số điện thoại VN | `lib/src/widgets/input/kit_phone_field.dart` | tự viết | Formatter và kiểm đầu số Việt Nam. |
| [x] | OTP | `lib/src/widgets/input/kit_otp_field.dart` | tự viết | Chỉ phần nhập: n ô, dán cả mã, autofill. API OTP chưa chốt trong contract. |
| [x] | Search | `lib/src/widgets/input/kit_search_field.dart` | có sẵn | `SearchBar` của `material_ui`. |
| [x] | Select dạng bottom sheet | `lib/src/widgets/input/kit_select_sheet.dart` | ghép lại | `showModalBottomSheet` và danh sách; chọn một và chọn nhiều. |
| [x] | Chọn ngày và khoảng ngày | `lib/src/widgets/input/kit_date_field.dart` | có sẵn | `showDatePicker` và `showDateRangePicker`. |
| [ ] | Chọn và crop ảnh | `example/lib/features/image_picker/` | ghép lại | Cần package ngoài stack và plugin native, nên đặt ở `example/`. |
| [x] | Tăng giảm số lượng | `lib/src/widgets/input/kit_quantity_stepper.dart` | ghép lại | Nút giảm, số, nút tăng; có giới hạn nhỏ nhất và lớn nhất. |
| [x] | Rating | `lib/src/widgets/input/kit_rating.dart` | ghép lại | Hàng icon sao, chạm để chọn, có chế độ chỉ xem. |

## Hiển thị

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [x] | Button loading | `lib/src/widgets/display/kit_button.dart` | ghép lại | Giữ nguyên kích thước khi loading, chặn bấm lúc đang tải. |
| [ ] | Card | `lib/src/widgets/display/kit_card.dart` | có sẵn | `Card` với khoảng cách và bo góc từ token. |
| [ ] | Avatar | `lib/src/widgets/display/kit_avatar.dart` | ghép lại | Ảnh, hoặc chữ viết tắt khi không có ảnh. |
| [ ] | Badge | `lib/src/widgets/display/kit_badge.dart` | có sẵn | `Badge`. |
| [ ] | Chip | `lib/src/widgets/display/kit_chip.dart` | có sẵn | Các loại chip của `material_ui`. |
| [ ] | Carousel | `lib/src/widgets/display/kit_carousel.dart` | có sẵn | `CarouselView`. |
| [ ] | Ảnh có cache | `lib/src/widgets/display/kit_cached_image.dart` | ghép lại | Cần package ngoài stack cho cache đĩa. Package dùng plugin native thì widget chuyển sang `example/`. |
| [ ] | Expandable text | `lib/src/widgets/display/kit_expandable_text.dart` | tự viết | Đo số dòng bằng `TextPainter`; nút xem thêm và thu gọn. |
| [ ] | Timeline | `lib/src/widgets/display/kit_timeline.dart` | tự viết | Mốc, đường nối, nội dung từng mốc. |
| [ ] | Chart | `lib/src/widgets/display/kit_chart.dart` | tự viết | Line và bar bằng `CustomPainter`. Cần loại chart khác thì hỏi trước khi thêm package. |

## List

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [ ] | Pull-to-refresh | `lib/src/widgets/list/kit_refresh.dart` | có sẵn | `RefreshIndicator`. |
| [ ] | Infinite scroll | `lib/src/widgets/list/kit_paged_list.dart` | ghép lại | Nhận danh sách, cờ còn trang, cờ đang tải, lỗi và `onLoadMore`. Logic paging ở mục Paging. |
| [ ] | Swipe action | `lib/src/widgets/list/kit_swipe_action.dart` | tự viết | Vuốt để lộ nút hành động. |
| [ ] | Kéo đổi thứ tự | `lib/src/widgets/list/kit_reorderable_list.dart` | có sẵn | `ReorderableListView`. |
| [ ] | Sticky header | `lib/src/widgets/list/kit_sticky_header.dart` | ghép lại | Ghép từ sliver có sẵn của Flutter. |
| [ ] | Header co giãn | `lib/src/widgets/list/kit_collapsing_header.dart` | có sẵn | `SliverAppBar` và `FlexibleSpaceBar`. |

## Phản hồi

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [x] | Snackbar | `lib/src/widgets/feedback/kit_snackbar.dart` | có sẵn | `SnackBar` với kiểu thành công, lỗi, thông tin. |
| [x] | Dialog | `lib/src/widgets/feedback/kit_dialog.dart` | có sẵn | `AlertDialog` cho xác nhận và thông báo. |
| [x] | Bottom sheet | `lib/src/widgets/feedback/kit_bottom_sheet.dart` | có sẵn | `showModalBottomSheet`, có thanh kéo, không bị bàn phím che. |
| [ ] | Skeleton | `lib/src/widgets/feedback/kit_skeleton.dart` | ghép lại | Khối giữ chỗ và `KitShimmer`. |
| [x] | Trạng thái rỗng | `lib/src/widgets/feedback/kit_empty_state.dart` | ghép lại | Icon, tiêu đề, mô tả, nút hành động. |
| [x] | Trạng thái lỗi | `lib/src/widgets/feedback/kit_error_state.dart` | ghép lại | Thông báo và nút thử lại do người dùng bấm. |
| [x] | Banner mất mạng | `lib/src/widgets/feedback/kit_offline_banner.dart` | ghép lại | Widget nhận cờ mất mạng. Phát hiện mất mạng nằm ở `example/lib/core/connectivity/` và cần package ngoài stack. |

## Điều hướng

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [ ] | Bottom nav | `lib/src/widgets/navigation/kit_bottom_nav.dart` | có sẵn | `NavigationBar`; `example/` nối với `StatefulShellRoute`. |
| [ ] | Nested nav | `example/lib/core/router/app_router.dart` | ghép lại | `StatefulShellRoute.indexedStack`, giữ state từng tab. |
| [ ] | Onboarding | `lib/src/widgets/navigation/kit_onboarding.dart` | ghép lại | `PageView`, chấm chỉ trang, nút bỏ qua và tiếp. |
| [ ] | Splash | `example/lib/features/auth/presentation/splash_screen.dart` | ghép lại | Hiện trong lúc khôi phục phiên đăng nhập. Splash native của Android cấu hình trong `example/android/`. |

## Animation

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [ ] | Stagger list | `lib/src/motion/kit_stagger_list.dart` | tự viết | `TweenAnimationBuilder` với độ trễ theo vị trí. |
| [ ] | Hero | `example/lib/gallery/motion/hero_page.dart` | có sẵn | `Hero`; chỉ có trang demo. |
| [ ] | Chuyển trang | `lib/src/motion/kit_page_transitions.dart` | ghép lại | `transitionsBuilder` dùng cho `CustomTransitionPage` của `go_router`. |
| [ ] | Nhấn co giãn | `lib/src/motion/kit_pressable.dart` | tự viết | Spring của `motor`. |
| [ ] | Shimmer | `lib/src/motion/kit_shimmer.dart` | tự viết | `AnimationController.repeat()` và `ShaderMask`; đứng yên khi giảm chuyển động. |
| [ ] | Số chạy | `lib/src/motion/kit_animated_number.dart` | tự viết | `TweenAnimationBuilder` trên số. |
| [ ] | Flip card | `lib/src/motion/kit_flip_card.dart` | tự viết | `TweenAnimationBuilder` và `Transform` xoay quanh trục dọc. |
| [ ] | Sheet dạng spring | `lib/src/motion/kit_spring_sheet.dart` | tự viết | Kéo thả với spring của `motor`. |
| [ ] | Tick thành công | `lib/src/motion/kit_success_check.dart` | tự viết | `CustomPainter` vẽ dấu tick theo tiến độ từ `TweenAnimationBuilder`. |

## Logic

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [ ] | API client | `example/lib/core/api/` | ghép lại | `dio`, `AuthInterceptor`, `ApiException` theo `docs/API_CONTRACT.md`. |
| [ ] | Đăng nhập và refresh | `example/lib/features/auth/` | tự viết | Register, login, logout, logout-all, me. Refresh nằm trong `AuthInterceptor`. |
| [ ] | Route guard | `example/lib/core/router/app_router.dart` | ghép lại | `redirect` đọc trạng thái đăng nhập từ Riverpod. |
| [ ] | Paging | `example/lib/core/api/cursor_page.dart` | tự viết | Model `CursorPage` và Notifier mẫu theo cursor. Feature demo dùng endpoint danh sách đầu tiên mà `nest-kit` có. |
| [ ] | Push và deep link | `example/lib/core/push/`, `example/lib/core/router/` | ghép lại | Deep link qua `go_router` và intent filter Android. Push cần package ngoài stack. |
| [ ] | Sinh trắc học | `example/lib/features/biometric/` | ghép lại | Cần package ngoài stack. |
| [ ] | Cache offline | `example/lib/core/cache/` | ghép lại | Cần package ngoài stack. Không dùng offline persistence của Riverpod vì còn experimental. |
| [ ] | Xin quyền | `example/lib/core/permissions/` | ghép lại | Cần package ngoài stack. |
| [x] | Đa ngôn ngữ | `example/lib/core/l10n/` | có sẵn | gen-l10n, tiếng Việt và tiếng Anh. |

## Helper

| Xong | Mục | File dự kiến | Nguồn | Ghi chú |
|---|---|---|---|---|
| [x] | `num`: định dạng tiền | `lib/src/utils/num_x.dart` | tự viết | `150000` thành `150.000 ₫`. |
| [x] | `DateTime`: ngày, tuần, tháng | `lib/src/utils/date_time_x.dart` | tự viết | Đầu và cuối ngày, tuần (bắt đầu thứ Hai), tháng; so cùng ngày. |
| [x] | `DateTime`: thời gian tương đối | `lib/src/utils/date_time_x.dart` | tự viết | "3 phút trước"; tiếng Việt và tiếng Anh theo `Locale` truyền vào. |
| [x] | `String`: bỏ dấu tiếng Việt | `lib/src/utils/string_x.dart` | tự viết | Dùng cho tìm kiếm không dấu, gồm cả `đ` và `Đ`. |
| [x] | `BuildContext`: lối tắt | `lib/src/utils/context_x.dart` | tự viết | Kích thước màn hình. Token theme và cờ giảm chuyển động đọc qua `lib/src/theme/theme_context.dart`. |

## Ngoài phạm vi

CI/CD, phát hành lên store, build iOS ở máy này, desktop.
