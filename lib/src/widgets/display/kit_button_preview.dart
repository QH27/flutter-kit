import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_button.dart';

@KitPreview(group: 'KitButton', name: 'mặc định')
Widget kitButtonDefault() => KitButton(label: 'Lưu', onPressed: () {});

@KitPreview(group: 'KitButton', name: 'biến thể')
Widget kitButtonVariants() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        KitButton(label: 'Chính', onPressed: () {}),
        KitButton(
          label: 'Phụ',
          variant: KitButtonVariant.secondary,
          onPressed: () {},
        ),
        KitButton(
          label: 'Viền',
          variant: KitButtonVariant.outlined,
          onPressed: () {},
        ),
        KitButton(
          label: 'Chữ',
          variant: KitButtonVariant.text,
          onPressed: () {},
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitButton', name: 'đang tải')
Widget kitButtonLoading() => KitButton(
  label: 'Đang lưu',
  isLoading: true,
  loadingSemanticsLabel: 'Đang lưu thay đổi',
  onPressed: () {},
);

@KitPreview(group: 'KitButton', name: 'vô hiệu')
Widget kitButtonDisabled() => const KitButton(label: 'Lưu', onPressed: null);

@KitPreview(group: 'KitButton', name: 'có biểu tượng')
Widget kitButtonWithIcon() =>
    KitButton(label: 'Lưu', icon: Icons.save, onPressed: () {});

@KitPreview(group: 'KitButton', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitButtonLargeText() =>
    KitButton(label: 'Lưu thay đổi', icon: Icons.save, onPressed: () {});
