import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitOfflineBanner] với công tắc bật/tắt trạng thái ngoại tuyến.
class KitOfflineBannerPage extends StatefulWidget {
  const KitOfflineBannerPage({super.key});

  @override
  State<KitOfflineBannerPage> createState() => _KitOfflineBannerPageState();
}

class _KitOfflineBannerPageState extends State<KitOfflineBannerPage> {
  bool _isOffline = true;
  int _retryCount = 0;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitOfflineBanner',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KitOfflineBanner(
            isOffline: _isOffline,
            message: 'Không có kết nối mạng',
            actionLabel: 'Thử lại',
            onAction: () {
              setState(() => _retryCount++);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text('Đã thử lại ($_retryCount lần)')),
                );
            },
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(spacing.md),
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Giả lập mất mạng'),
                  value: _isOffline,
                  onChanged: (value) => setState(() => _isOffline = value),
                ),
                SizedBox(height: spacing.sm),
                Text(
                  'Số lần bấm thử lại: $_retryCount',
                  style: context.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
