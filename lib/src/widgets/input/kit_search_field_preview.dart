import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_search_field.dart';

@KitPreview(group: 'KitSearchField', name: 'mặc định')
Widget kitSearchFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSearchField(
      hintText: 'Tìm kiếm sản phẩm...',
      clearSemanticsLabel: 'Xoá nội dung tìm kiếm',
      onChanged: (_) {},
    ),
  ),
);

@KitPreview(group: 'KitSearchField', name: 'vô hiệu')
Widget kitSearchFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitSearchField(
      hintText: 'Tìm kiếm tạm khoá',
      clearSemanticsLabel: 'Xoá nội dung tìm kiếm',
      enabled: false,
    ),
  ),
);

@KitPreview(group: 'KitSearchField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitSearchFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitSearchField(
      hintText: 'Tìm kiếm...',
      clearSemanticsLabel: 'Xoá nội dung tìm kiếm',
      onChanged: (_) {},
    ),
  ),
);
