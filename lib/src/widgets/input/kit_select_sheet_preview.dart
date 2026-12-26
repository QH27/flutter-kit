import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_select_sheet.dart';

const _previewOptions = [
  KitSelectOption(value: 'hn', label: 'Hà Nội', subtitle: 'Thủ đô'),
  KitSelectOption(value: 'hcm', label: 'TP. Hồ Chí Minh', subtitle: 'Miền Nam'),
  KitSelectOption(value: 'dn', label: 'Đà Nẵng', subtitle: 'Miền Trung'),
];

@KitPreview(group: 'KitSelectField', name: 'mặc định')
Widget kitSelectFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSelectField<String>(
      label: 'Tỉnh / thành phố',
      hint: 'Chọn tỉnh / thành phố',
      options: _previewOptions,
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitSelectField', name: 'đã chọn')
Widget kitSelectFieldSelected() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSelectField<String>(
      value: 'hn',
      label: 'Tỉnh / thành phố',
      helperText: 'Dùng cho địa chỉ giao hàng.',
      prefixIcon: const Icon(Icons.location_city_outlined),
      searchable: true,
      searchHintText: 'Tìm tỉnh / thành phố...',
      clearSemanticsLabel: 'Xoá từ khoá',
      emptyTitle: 'Không tìm thấy kết quả',
      options: _previewOptions,
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitSelectField', name: 'lỗi')
Widget kitSelectFieldError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSelectField<String>(
      label: 'Tỉnh / thành phố',
      hint: 'Chọn tỉnh / thành phố',
      errorText: 'Vui lòng chọn tỉnh / thành phố.',
      options: _previewOptions,
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitSelectField', name: 'vô hiệu')
Widget kitSelectFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSelectField<String>(
      value: 'dn',
      label: 'Tỉnh / thành phố',
      enabled: false,
      options: _previewOptions,
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitSelectField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitSelectFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSelectField<String>(
      value: 'hcm',
      label: 'Tỉnh / thành phố',
      helperText: 'Kiểm tra hiển thị khi chữ phóng to.',
      options: _previewOptions,
      onChanged: (_) {},
    ),
  ),
);
