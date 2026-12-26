import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitSearchField].
class KitSearchFieldPage extends StatefulWidget {
  const KitSearchFieldPage({super.key});

  @override
  State<KitSearchFieldPage> createState() => _KitSearchFieldPageState();
}

class _KitSearchFieldPageState extends State<KitSearchFieldPage> {
  String _liveQuery = '';
  String _debouncedQuery = '';
  String _submittedQuery = '';

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitSearchField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Tìm kiếm trực tiếp', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitSearchField(
            hintText: 'Nhập từ khoá...',
            clearSemanticsLabel: 'Xoá từ khoá',
            onChanged: (value) => setState(() => _liveQuery = value),
          ),
          SizedBox(height: spacing.xs),
          Text('Giá trị hiện tại: $_liveQuery'),
          SizedBox(height: spacing.lg),
          Text(
            'Tìm kiếm có debounce (300ms)',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          KitSearchField(
            hintText: 'Tìm sau 300ms...',
            clearSemanticsLabel: 'Xoá từ khoá',
            debounceDuration: const Duration(milliseconds: 300),
            onChanged: (value) => setState(() => _debouncedQuery = value),
            onSubmitted: (value) => setState(() => _submittedQuery = value),
          ),
          SizedBox(height: spacing.xs),
          Text('Kết quả debounce: $_debouncedQuery'),
          if (_submittedQuery.isNotEmpty) ...[
            SizedBox(height: spacing.xs),
            Text('Đã gửi: $_submittedQuery'),
          ],
          SizedBox(height: spacing.lg),
          Text('Vô hiệu', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitSearchField(
            hintText: 'Tìm kiếm tạm khoá',
            clearSemanticsLabel: 'Xoá từ khoá',
            enabled: false,
          ),
        ],
      ),
    );
  }
}
