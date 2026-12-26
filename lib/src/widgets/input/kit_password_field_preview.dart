import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_password_field.dart';

@KitPreview(group: 'KitPasswordField', name: 'mặc định')
Widget kitPasswordFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPasswordField(
      initialValue: 'matkhau123',
      label: 'Mật khẩu',
      helperText: 'Ít nhất 8 ký tự.',
      showPasswordLabel: 'Hiện mật khẩu',
      hidePasswordLabel: 'Ẩn mật khẩu',
    ),
  ),
);

@KitPreview(group: 'KitPasswordField', name: 'lỗi')
Widget kitPasswordFieldError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPasswordField(
      initialValue: '123',
      label: 'Mật khẩu',
      errorText: 'Mật khẩu phải có ít nhất 8 ký tự.',
      showPasswordLabel: 'Hiện mật khẩu',
      hidePasswordLabel: 'Ẩn mật khẩu',
    ),
  ),
);

@KitPreview(group: 'KitPasswordField', name: 'vô hiệu')
Widget kitPasswordFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPasswordField(
      initialValue: 'matkhau123',
      label: 'Mật khẩu',
      enabled: false,
      showPasswordLabel: 'Hiện mật khẩu',
      hidePasswordLabel: 'Ẩn mật khẩu',
    ),
  ),
);

@KitPreview(group: 'KitPasswordField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitPasswordFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPasswordField(
      initialValue: 'matkhau123',
      label: 'Mật khẩu',
      helperText: 'Kiểm tra hiển thị khi phóng to chữ.',
      showPasswordLabel: 'Hiện mật khẩu',
      hidePasswordLabel: 'Ẩn mật khẩu',
    ),
  ),
);
