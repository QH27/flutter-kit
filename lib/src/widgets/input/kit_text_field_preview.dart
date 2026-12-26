import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_text_field.dart';

@KitPreview(group: 'KitTextField', name: 'mặc định')
Widget kitTextFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextField(
      label: 'Email',
      hint: 'ten@congty.vn',
      helperText: 'Dùng để đăng nhập và nhận thông báo.',
    ),
  ),
);

@KitPreview(group: 'KitTextField', name: 'có xoá và biểu tượng')
Widget kitTextFieldWithClearAndPrefix() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextField(
      initialValue: 'Nguyễn Văn A',
      label: 'Họ và tên',
      prefixIcon: Icon(Icons.person_outline),
      showClearButton: true,
      clearSemanticsLabel: 'Xoá nội dung',
    ),
  ),
);

@KitPreview(group: 'KitTextField', name: 'lỗi')
Widget kitTextFieldError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextField(
      initialValue: 'abc',
      label: 'Email',
      errorText: 'Địa chỉ email chưa đúng định dạng.',
      prefixIcon: Icon(Icons.email_outlined),
    ),
  ),
);

@KitPreview(group: 'KitTextField', name: 'vô hiệu')
Widget kitTextFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextField(
      initialValue: 'Không thể chỉnh sửa',
      label: 'Mã tài khoản',
      enabled: false,
    ),
  ),
);

@KitPreview(group: 'KitTextField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitTextFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextField(
      initialValue: 'Văn bản phóng to',
      label: 'Tên hiển thị',
      helperText: 'Kiểm tra hiển thị khi chữ phóng to.',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá nội dung',
    ),
  ),
);
