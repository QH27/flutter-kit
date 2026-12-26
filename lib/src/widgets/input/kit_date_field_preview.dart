import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_date_field.dart';

@KitPreview(group: 'KitDateField', name: 'mặc định')
Widget kitDateFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitDateField(
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      label: 'Ngày sinh',
      hint: 'dd/MM/yyyy',
      helperText: 'Chạm để chọn ngày từ lịch.',
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitDateField', name: 'đã chọn và có xoá')
Widget kitDateFieldSelectedWithClear() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitDateField(
      value: DateTime(2026, 12, 25),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      label: 'Ngày giao hàng',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá ngày đã chọn',
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitDateField', name: 'khoảng ngày')
Widget kitDateRangeFieldPreview() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitDateRangeField(
      value: DateTimeRange(
        start: DateTime(2026, 12, 20),
        end: DateTime(2026, 12, 26),
      ),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      label: 'Khoảng thời gian',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá khoảng ngày',
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitDateField', name: 'lỗi')
Widget kitDateFieldError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitDateField(
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      label: 'Ngày hết hạn',
      hint: 'dd/MM/yyyy',
      errorText: 'Vui lòng chọn ngày hết hạn.',
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitDateField', name: 'vô hiệu')
Widget kitDateFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitDateField(
      value: DateTime(2026, 1, 1),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      label: 'Ngày tạo',
      enabled: false,
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitDateField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitDateFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitDateField(
      value: DateTime(2026, 12, 25),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      label: 'Ngày hẹn',
      helperText: 'Kiểm tra hiển thị khi chữ phóng to.',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá ngày',
      onChanged: (_) {},
    ),
  ),
);
