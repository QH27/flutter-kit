import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

const _longParagraph =
    'Flutter Kit cung cấp các widget dùng chung theo chuẩn Material 3, '
    'lấy toàn bộ màu sắc, kiểu chữ, khoảng cách, bo góc và thời lượng chuyển '
    'động từ theme. Widget này tự đo chiều cao thực tế bằng TextPainter theo '
    'chiều rộng hiện tại và hệ số phóng to chữ của thiết bị, đảm bảo chỉ hiển '
    'thị nút mở rộng khi nội dung thật sự vượt quá số dòng giới hạn.';

const _shortParagraph =
    'Nội dung ngắn nằm gọn trong giới hạn ba dòng mặc định.';

/// Trang xem thử các trạng thái của [KitExpandableText].
class KitExpandableTextPage extends StatefulWidget {
  const KitExpandableTextPage({super.key});

  @override
  State<KitExpandableTextPage> createState() => _KitExpandableTextPageState();
}

class _KitExpandableTextPageState extends State<KitExpandableTextPage> {
  bool _isDefaultExpanded = false;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return GalleryScaffold(
      title: 'KitExpandableText',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Mặc định (3 dòng)', style: textTheme.titleMedium),
          SizedBox(height: spacing.xs),
          Text(
            _isDefaultExpanded
                ? 'Trạng thái: Đang mở rộng'
                : 'Trạng thái: Đang thu gọn',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: spacing.sm),
          KitExpandableText(
            text: _longParagraph,
            expandLabel: 'Xem thêm',
            collapseLabel: 'Thu gọn',
            onExpandedChanged: (expanded) =>
                setState(() => _isDefaultExpanded = expanded),
          ),
          SizedBox(height: spacing.lg),
          Text('Mở rộng sẵn', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitExpandableText(
            text: _longParagraph,
            expandLabel: 'Xem thêm',
            collapseLabel: 'Thu gọn',
            initiallyExpanded: true,
          ),
          SizedBox(height: spacing.lg),
          Text('Văn bản ngắn (ẩn nút)', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitExpandableText(
            text: _shortParagraph,
            expandLabel: 'Xem thêm',
            collapseLabel: 'Thu gọn',
          ),
          SizedBox(height: spacing.lg),
          Text('2 dòng & kiểu nút tùy chỉnh', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitExpandableText(
            text: _longParagraph,
            expandLabel: 'Đọc toàn bộ',
            collapseLabel: 'Ẩn bớt',
            trimLines: 2,
            toggleStyle: textTheme.labelLarge?.copyWith(
              color: colorScheme.secondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Văn bản rỗng', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitExpandableText(
            text: '',
            expandLabel: 'Xem thêm',
            collapseLabel: 'Thu gọn',
          ),
        ],
      ),
    );
  }
}
