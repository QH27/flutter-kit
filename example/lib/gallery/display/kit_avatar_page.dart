import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các kích thước và trạng thái của [KitAvatar].
class KitAvatarPage extends StatelessWidget {
  const KitAvatarPage({super.key});

  void _showTapped(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Đã chạm avatar: $label')));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitAvatar',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Kích thước', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.md,
            runSpacing: spacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: const [
              KitAvatar(name: 'An', size: KitAvatarSize.sm),
              KitAvatar(name: 'Nguyễn Văn Bình', size: KitAvatarSize.md),
              KitAvatar(name: 'Trần Thị Chi', size: KitAvatarSize.lg),
              KitAvatar(name: 'Lê Minh Dũng', size: KitAvatarSize.xl),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text('Biểu tượng fallback', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.md,
            runSpacing: spacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const KitAvatar(),
              const KitAvatar(
                icon: Icons.support_agent_outlined,
                size: KitAvatarSize.lg,
              ),
              KitAvatar(
                name: 'Khách hàng',
                backgroundColor: context.colorScheme.secondaryContainer,
                foregroundColor: context.colorScheme.onSecondaryContainer,
              ),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Tương tác (vùng chạm >= 48dp)',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: KitAvatar(
              name: 'Phạm Quang',
              size: KitAvatarSize.sm,
              semanticsLabel: 'Mở hồ sơ Phạm Quang',
              onTap: () => _showTapped(context, 'Phạm Quang'),
            ),
          ),
        ],
      ),
    );
  }
}
