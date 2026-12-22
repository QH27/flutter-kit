---
name: add-feature
description: Thêm logic mẫu theo feature trong example/lib/features/ của flutter-kit, gồm model freezed, repository dùng dio, Riverpod Notifier, màn hình đủ 4 trạng thái, route và test Notifier với repository giả. Dùng khi thêm một luồng có gọi API, có state hoặc có màn hình mới vào app example.
---

# Thêm feature trong `example/lib/features/`

Đọc trước: `CLAUDE.md`, `docs/API_CONTRACT.md`, mục 4, 7, 8 của `docs/ARCHITECTURE.md`.

Mỗi feature có 3 lớp trong `example/lib/features/<feature>/`: `data/`, `application/`, `presentation/`. Widget không gọi repository trực tiếp.

## Các bước

1. **Đối chiếu `docs/API_CONTRACT.md`.** Ghi ra endpoint, method, body, status thành công, các `errorCode` có thể gặp, kiểu danh sách (cursor hay offset). Endpoint hay field chưa có trong contract thì dừng và hỏi: contract chốt ở `nest-kit`, không tự đặt ở client.
2. **Viết model `freezed`** ở `example/lib/features/<feature>/data/models/<tên>.dart`:
   - Class `abstract` hoặc `sealed` theo `freezed` 4, có `fromJson`. `Map<String, dynamic>` chỉ ở chữ ký `fromJson`/`toJson`.
   - Thời điểm là `DateTime` parse từ ISO 8601 UTC. Ngày không giờ dùng `JsonConverter` riêng. Tiền dùng `Money`.
   - Field bắt buộc theo contract thì không nullable. Field có thể vắng mới để nullable.
   - Sinh code: `cd example; dart run build_runner build`.
3. **Viết repository** ở `example/lib/features/<feature>/data/<feature>_repository.dart`:
   - Class cụ thể, nhận `Dio` qua constructor; provider viết tay cùng file: `final <feature>RepositoryProvider = Provider<XRepository>((ref) => XRepository(ref.watch(dioProvider)));`.
   - Mỗi method gọi một endpoint, trả model. Lỗi API để `ApiException` của `example/lib/core/api/` đi lên, không bắt rồi trả `null` hay danh sách rỗng.
   - Danh sách theo cursor trả `CursorPage<T>` từ `example/lib/core/api/cursor_page.dart`.
4. **Viết Notifier** ở `example/lib/features/<feature>/application/<feature>_notifier.dart`:
   - `AsyncNotifier` hoặc `Notifier` của Riverpod 3, provider viết tay (`AsyncNotifierProvider`, `NotifierProvider`) cùng file.
   - Đọc repository bằng `ref.watch(<feature>RepositoryProvider)` trong `build`.
   - Sau mỗi `await`, kiểm `if (!ref.mounted) return;` trước khi gán `state`.
   - Lỗi để thành `AsyncError`. Không tự thử lại; retry của Riverpod đã tắt ở `ProviderScope`.
   - Không dùng mutations hay offline persistence (experimental).
5. **Viết màn hình** ở `example/lib/features/<feature>/presentation/<tên>_screen.dart`:
   - `ConsumerWidget`, `switch (ref.watch(<feature>Provider))` với `AsyncLoading`, `AsyncError`, `AsyncData`, và nhánh dữ liệu rỗng trong `AsyncData`.
   - Đủ 4 trạng thái: loading (`KitSkeleton`), lỗi (`KitErrorState` với nút thử lại do người dùng bấm), rỗng (`KitEmptyState`), có dữ liệu.
   - Lỗi rẽ nhánh theo `errorCode`, ví dụ `validation_failed` thì hiện `fieldErrors` cạnh ô nhập.
   - Dùng widget của `flutter_kit`; chuỗi hiển thị lấy từ `AppLocalizations.of(context)`, thêm key vào `example/lib/core/l10n/app_vi.arb` và `app_en.arb`.
6. **Khai báo route** trong `example/lib/core/router/app_router.dart`. Route cần đăng nhập thì để `redirect` xử lý. Tham số đường dẫn tách bằng map pattern, không dùng `!`.
7. **Test Notifier với repository giả** ở `example/test/features/<feature>/application/<feature>_notifier_test.dart`:
   - `class Fake<Feature>Repository implements <Feature>Repository`, trả dữ liệu hoặc ném `ApiException` theo từng test.
   - `ProviderContainer.test(retry: (_, _) => null, overrides: [<feature>RepositoryProvider.overrideWithValue(Fake<Feature>Repository())])`. Kiểm tham số của `ProviderContainer.test` trong Riverpod đang cài.
   - Test đủ: thành công có dữ liệu, thành công rỗng, lỗi API giữ nguyên `errorCode`, và với danh sách thì tải trang tiếp và hết trang (`nextCursor` là `null`).
   - Không giả Notifier, không dùng `mockito`.
8. **Kiểm feature không import lẫn nhau:** tìm các dòng import chứa `features/` trong `example/lib/features/<feature>/`; mọi kết quả phải trỏ về chính `<feature>`. Thứ cần dùng chung thì chuyển vào `example/lib/core/`.
9. **Chạy kiểm tra** trong `example/`: `dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test`. Rồi tick mục trong `docs/SCOPE.md`.

## Xong khi

- Màn hình có đủ 4 trạng thái: loading, lỗi, rỗng, có dữ liệu.
- Test Notifier với repository giả qua.
- Feature không import feature khác.
- Model, endpoint và `errorCode` khớp `docs/API_CONTRACT.md`.
- `dart format`, `flutter analyze`, `flutter test` sạch và mục đã tick trong `docs/SCOPE.md`.

## Báo cáo

Liệt kê endpoint đã dùng, file đã tạo, test đã thêm, đã chạy với `nest-kit` thật hay chỉ với repository giả, và phần chưa kiểm chứng (iOS).
