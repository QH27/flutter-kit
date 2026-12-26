import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các biến thể và trạng thái của [KitCard].
class KitCardPage extends StatefulWidget {
  const KitCardPage({super.key});

  @override
  State<KitCardPage> createState() => _KitCardPageState();
}

class _KitCardPageState extends State<KitCardPage> {
  bool _enabled = true;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitCard',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Biến thể', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitCard(
            child: Text('Elevated card: nổi nhẹ so với nền mặc định.'),
          ),
          SizedBox(height: spacing.sm),
          const KitCard(
            variant: KitCardVariant.filled,
            child: Text('Filled card: tách biệt nhẹ nhàng với nền.'),
          ),
          SizedBox(height: spacing.sm),
          const KitCard(
            variant: KitCardVariant.outlined,
            child: Text('Outlined card: có đường viền rõ ràng.'),
          ),
          SizedBox(height: spacing.lg),
          Text('Tương tác', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Cho phép tương tác'),
            value: _enabled,
            onChanged: (value) => setState(() => _enabled = value),
          ),
          SizedBox(height: spacing.xs),
          KitCard(
            variant: KitCardVariant.outlined,
            enabled: _enabled,
            semanticsLabel: 'Thẻ tương tác mẫu',
            onTap: () => _showMessage(context, 'Đã chạm vào thẻ'),
            onLongPress: () => _showMessage(context, 'Đã nhấn giữ thẻ'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: spacing.xs,
              children: [
                Text('Chạm hoặc nhấn giữ', style: context.textTheme.titleSmall),
                const Text('Thẻ hỗ trợ InkWell và trạng thái vô hiệu hóa.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
