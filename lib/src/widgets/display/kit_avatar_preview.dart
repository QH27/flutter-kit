import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_avatar.dart';

@KitPreview(group: 'KitAvatar', name: 'kích thước')
Widget kitAvatarSizes() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: const [
        KitAvatar(name: 'An', size: KitAvatarSize.sm),
        KitAvatar(name: 'Nguyễn Văn Bình', size: KitAvatarSize.md),
        KitAvatar(name: 'Trần Thị Chi', size: KitAvatarSize.lg),
        KitAvatar(name: 'Lê Minh Dũng', size: KitAvatarSize.xl),
      ],
    ),
  ),
);

@KitPreview(group: 'KitAvatar', name: 'fallback biểu tượng và tương tác')
Widget kitAvatarFallback() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.md,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const KitAvatar(),
        const KitAvatar(icon: Icons.storefront_outlined),
        KitAvatar(
          name: 'Phạm Quang',
          size: KitAvatarSize.sm,
          semanticsLabel: 'Hồ sơ Phạm Quang',
          onTap: () {},
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitAvatar', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitAvatarLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const Wrap(
      spacing: 8,
      children: [
        KitAvatar(name: 'Đức Minh', size: KitAvatarSize.sm),
        KitAvatar(name: 'Nguyễn Ánh', size: KitAvatarSize.md),
        KitAvatar(name: 'Hoàng Long', size: KitAvatarSize.lg),
      ],
    ),
  ),
);
