import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_expandable_text.dart';

const _sampleLongText =
    'Flutter Kit cung cấp bộ widget dùng chung theo chuẩn Material 3, '
    'đồng bộ token màu sắc, khoảng cách, bo góc và thời lượng chuyển động. '
    'Tất cả thành phần đều tôn trọng cài đặt giảm chuyển động của hệ thống, '
    'hỗ trợ phóng to chữ 2.0 và được kiểm thử kỹ ở màn hình hẹp để hạn chế '
    'tối đa lỗi tràn bố cục trong ứng dụng thực tế.';

const _sampleShortText = 'Đoạn mô tả ngắn gọn vừa trong giới hạn ba dòng.';

@KitPreview(group: 'KitExpandableText', name: 'mặc định')
Widget kitExpandableTextDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitExpandableText(
      text: _sampleLongText,
      expandLabel: 'Xem thêm',
      collapseLabel: 'Thu gọn',
    ),
  ),
);

@KitPreview(group: 'KitExpandableText', name: 'mở rộng')
Widget kitExpandableTextExpanded() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitExpandableText(
      text: _sampleLongText,
      expandLabel: 'Xem thêm',
      collapseLabel: 'Thu gọn',
      initiallyExpanded: true,
    ),
  ),
);

@KitPreview(group: 'KitExpandableText', name: 'văn bản ngắn')
Widget kitExpandableTextShort() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitExpandableText(
      text: _sampleShortText,
      expandLabel: 'Xem thêm',
      collapseLabel: 'Thu gọn',
    ),
  ),
);

@KitPreview(
  group: 'KitExpandableText',
  name: 'chữ 2.0',
  size: Size(320, 260),
  textScaleFactor: 2,
)
Widget kitExpandableTextLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitExpandableText(
      text: _sampleLongText,
      expandLabel: 'Xem thêm',
      collapseLabel: 'Thu gọn',
      trimLines: 2,
    ),
  ),
);
