import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_text_area.dart';

@KitPreview(group: 'KitTextArea', name: 'mặc định')
Widget kitTextAreaDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextArea(
      label: 'Ghi chú',
      hint: 'Nhập mô tả chi tiết...',
      maxLength: 200,
    ),
  ),
);

@KitPreview(group: 'KitTextArea', name: 'lỗi')
Widget kitTextAreaError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextArea(
      initialValue: 'Quá ngắn',
      label: 'Nội dung phản hồi',
      errorText: 'Vui lòng nhập ít nhất 20 ký tự.',
      maxLength: 200,
    ),
  ),
);

@KitPreview(group: 'KitTextArea', name: 'vô hiệu')
Widget kitTextAreaDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextArea(
      initialValue: 'Ghi chú đã được khoá sau khi xác nhận.',
      label: 'Ghi chú',
      enabled: false,
    ),
  ),
);

@KitPreview(group: 'KitTextArea', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitTextAreaLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitTextArea(
      initialValue: 'Dòng 1\nDòng 2',
      label: 'Mô tả',
      helperText: 'Hiển thị nhiều dòng khi phóng to chữ.',
      maxLength: 200,
    ),
  ),
);
