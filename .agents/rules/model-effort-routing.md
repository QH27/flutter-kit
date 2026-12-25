---
description: Đánh giá độ phức tạp của từng task trước khi làm hoặc giao subagent/trigger, chọn đúng model tier và mức effort để tối ưu token mà vẫn đảm bảo chất lượng nghiệp vụ.
---

# Quy tắc chọn Model & Effort (Tối ưu Token)

Người sở hữu repo đã ủy quyền tường minh cho agent đánh giá độ phức tạp của mỗi task/milestone và chọn model tier cùng mức effort phù hợp (ưu tiên thay cho việc mặc định mọi thứ ở mức cao nhất).

## 1. Bảng phân loại 3 mức

| Mức | Antigravity (`Model` / `model_tier`) | Claude Code tham chiếu | Mức Effort | Khi nào dùng |
|---|---|---|---|---|
| **Nhẹ (Light)** | `flash_lite` | `haiku` | Thấp (Low) | Tra cứu nhanh read-only, kiểm trạng thái `PROGRESS.md`/`git status`, cập nhật checkbox `docs/SCOPE.md`, sửa 1–2 dòng tài liệu, kiểm tra phiên rảnh khi milestone đã xong. |
| **Trung bình (Medium)** | `flash` | `sonnet` | Trung bình (Medium) | Helper thuần (`lib/src/utils/`), widget bọc `material_ui`/`cupertino_ui` theo pattern có sẵn, trang gallery, file `*_preview.dart`, widget test tiêu chuẩn, l10n ARB. |
| **Nặng (Heavy)** | `pro` | `opus` | Cao (High) | Thiết kế kiến trúc/API công khai, logic nghiệp vụ nhiều edge case (`KitMoneyField`, `KitPhoneField`, `KitOtpField`), `CustomPainter`/`TextPainter` (`KitChart`, `KitExpandableText`, `KitSuccessCheck`), vật lý spring `motor` 2.0 (`KitPressable`, `KitSpringSheet`), concurrency/bảo mật (`AuthInterceptor` single-flight refresh, `TokenStorage`, `GoRouter` guard), debug nguyên nhân gốc (`debug-with-evidence`), review tổng kết milestone lớn. |

## 2. Cách áp dụng

1. **Đánh giá trước khi chạy hoặc giao việc:** Với mọi subagent (`invoke_subagent`), truyền đúng `Model` (`flash_lite`, `flash`, hoặc `pro`) tương ứng độ phức tạp của phần việc thay vì dùng một mức cố định.
2. **Với lịch tự động (scheduled triggers):** Dùng phiên hội thoại mới (`resume_current_conversation: false`) và cập nhật `model_tier` cho milestone kế tiếp ngay sau khi đóng milestone hiện tại.
3. **Leo thang có kiểm soát (Escalation):** Nếu task chạy ở `flash_lite` hoặc `flash` gặp lỗi Gate lặp lại, lỗi type/layout phức tạp hoặc blocker không rõ nguyên nhân gốc, nâng lên 1 bậc (`flash` → `pro`) để xử lý dứt điểm — không vòng lặp sửa mò gây đốt token.
4. **Hạ bậc khi đã xong:** Khi toàn bộ milestone tự động đã hoàn tất và chỉ còn mục chờ người dùng quyết (như nối `nest-kit` hoặc duyệt package ngoài stack), hạ `model_tier` về `flash_lite` để các lượt kiểm tra định kỳ gần như không tốn token.
5. **Giữ suy luận tương xứng:** Kết hợp với skill `ponytail` — không viết dư lớp trừu tượng, không đọc lặp toàn bộ file đã biết; ưu tiên `graphify` hoặc tìm kiếm mục tiêu thay vì quét rộng.
