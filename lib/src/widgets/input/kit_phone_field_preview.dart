import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_phone_field.dart';

@KitPreview(group: 'KitPhoneField', name: 'mặc định')
Widget kitPhoneFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPhoneField(
      label: 'Số điện thoại',
      hint: '0912 345 678',
      helperText: 'Hỗ trợ dán định dạng +84.',
    ),
  ),
);

@KitPreview(group: 'KitPhoneField', name: 'có giá trị và nút xoá')
Widget kitPhoneFieldFilled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPhoneField(
      initialValue: '0912345678',
      label: 'Số điện thoại nhận hàng',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá số điện thoại',
    ),
  ),
);

@KitPreview(group: 'KitPhoneField', name: 'lỗi')
Widget kitPhoneFieldError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPhoneField(
      initialValue: '0123456789',
      label: 'Số điện thoại',
      errorText: 'Số điện thoại Việt Nam chưa hợp lệ.',
    ),
  ),
);

@KitPreview(group: 'KitPhoneField', name: 'vô hiệu')
Widget kitPhoneFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPhoneField(
      initialValue: '0987654321',
      label: 'Số điện thoại đăng ký',
      enabled: false,
    ),
  ),
);

@KitPreview(group: 'KitPhoneField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitPhoneFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitPhoneField(
      initialValue: '0912345678',
      label: 'Số điện thoại liên hệ',
      helperText: 'Kiểm tra khi phóng to chữ.',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá số điện thoại',
    ),
  ),
);
