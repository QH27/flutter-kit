import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitErrorState] với công tắc mô phỏng trạng thái đang thử lại.
class KitErrorStatePage extends StatefulWidget {
  const KitErrorStatePage({super.key});

  @override
  State<KitErrorStatePage> createState() => _KitErrorStatePageState();
}

class _KitErrorStatePageState extends State<KitErrorStatePage> {
  bool _isRetrying = false;
  int _retryCount = 0;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitErrorState',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Đang thử lại'),
            value: _isRetrying,
            onChanged: (value) => setState(() => _isRetrying = value),
          ),
          SizedBox(height: spacing.md),
          Card(
            child: KitErrorState(
              title: 'Không thể tải danh sách',
              description: 'Số lần thử lại: $_retryCount',
              retryLabel: 'Thử lại',
              isRetrying: _isRetrying,
              onRetry: () => setState(() {
                _retryCount++;
                _isRetrying = true;
              }),
            ),
          ),
        ],
      ),
    );
  }
}
