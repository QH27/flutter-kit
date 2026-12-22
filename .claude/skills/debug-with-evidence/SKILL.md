---
name: debug-with-evidence
description: Tìm nguyên nhân gốc của lỗi bằng bằng chứng trước khi sửa, rồi sửa nhỏ nhất và kiểm lại đúng kịch bản lỗi ban đầu. Dùng khi có bug, test đỏ, lỗi build, lỗi analyzer khó hiểu, crash hoặc hành vi khác mong đợi trong flutter-kit.
---

# Debug bằng bằng chứng

Chưa có bằng chứng thì chưa sửa code. Skill này đi trước `dart-fix-runtime-errors` và `flutter-fix-layout-issues`; hai skill đó chỉ dùng để tham khảo cách sửa sau khi đã biết nguyên nhân.

## Các bước

1. **Ghi lại vấn đề.** Viết ba dòng:
   - Đang xảy ra gì: thông báo lỗi nguyên văn, bước tái hiện, thiết bị (Android emulator, máy thật, test).
   - Mong đợi gì: theo `docs/API_CONTRACT.md`, `docs/ARCHITECTURE.md`, dartdoc hay test.
   - Hai thứ tách nhau ở đâu: bước cuối còn đúng và bước đầu tiên đã sai.
2. **Nêu một giả thuyết nhỏ nhất** giải thích chỗ tách nhau đó. Mỗi lần chỉ một giả thuyết.
3. **Nói trước** nếu giả thuyết đúng thì phải thấy gì: giá trị nào, dòng log nào, request nào, test nào đỏ hay xanh.
4. **Thu bằng chứng** bằng cách phù hợp nhất:
   - Stack trace đầy đủ. Lỗi layout thì tìm lỗi gốc phía trên "RenderBox was not laid out".
   - Giá trị biến tại điểm nghi ngờ.
   - Request và response: method, URL, header `Authorization` (che token), status, body lỗi gồm `errorCode` và `requestId`.
   - Một test tái hiện lỗi, ưu tiên cách này vì dùng lại được ở bước 8.
   - Log có chủ đích bằng `debugPrint` ngay tại điểm nghi ngờ, ghi rõ đang kiểm điều gì. Xóa log sau khi xong.
   - Lỗi analyzer hay build: chạy lại `flutter analyze` hoặc lệnh build và chép nguyên văn.
5. **Bằng chứng trái giả thuyết thì bỏ giả thuyết, không sửa code.** Quay lại bước 2 với giả thuyết mới, dựa trên bằng chứng vừa thu.
6. **Phân biệt triệu chứng với nguyên nhân gốc.** Hỏi "vì sao" cho tới khi gặp chỗ đầu tiên code làm trái với contract, tài liệu hay type. Không dừng ở chỗ lỗi hiện ra.
7. **Sửa nhỏ nhất ở nguyên nhân gốc.**
   - Không thêm `try/catch` nuốt lỗi, `?? giá trị mặc định`, retry, `!`, `dynamic` hay `// ignore:` để lỗi biến mất.
   - Không refactor phần không liên quan. Thấy lỗi khác thì ghi vào báo cáo, không tự sửa.
   - Không chắc API thư viện thì đọc tài liệu đúng phiên bản trong `pubspec.lock`.
8. **Chạy lại đúng kịch bản lỗi ban đầu.**
   - Test ở bước 4 giờ phải xanh và được giữ lại trong `test/` hoặc `example/test/`.
   - Tái hiện lại các bước ở bước 1 trên đúng thiết bị đó.
   - Chạy `flutter analyze` và `flutter test` ở gốc và trong `example/` để chắc không làm hỏng chỗ khác.

## Xong khi

Báo cáo có đủ 5 mục:

1. **Phát hiện:** đang xảy ra gì, mong đợi gì, chỗ tách nhau.
2. **Bằng chứng:** stack trace, giá trị, request/response, test hay log đã thu, kèm giả thuyết nào bị loại và vì sao.
3. **Nguyên nhân gốc:** một câu, chỉ đúng file và dòng.
4. **Cách sửa:** thay đổi nhỏ nhất đã làm và vì sao nó nằm ở nguyên nhân gốc.
5. **Kiểm chứng:** test nào đã thêm, kịch bản nào đã chạy lại, trên thiết bị nào, kết quả.

Thiếu bằng chứng thì nói rõ đang thiếu gì và cần làm gì để có, không đoán nguyên nhân và không sửa. Phần không kiểm được ở máy này, như iOS, ghi là chưa kiểm chứng.
