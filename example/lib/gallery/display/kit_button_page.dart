import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các biến thể và trạng thái của [KitButton].
class KitButtonPage extends StatefulWidget {
  const KitButtonPage({super.key});

  @override
  State<KitButtonPage> createState() => _KitButtonPageState();
}

class _KitButtonPageState extends State<KitButtonPage> {
  bool _isLoading = false;

  void _showTapped(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Đã bấm: $label')));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitButton',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Biến thể', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              KitButton(
                label: 'Chính',
                isLoading: _isLoading,
                loadingSemanticsLabel: 'Đang xử lý',
                onPressed: () => _showTapped(context, 'Chính'),
              ),
              KitButton(
                label: 'Phụ',
                variant: KitButtonVariant.secondary,
                isLoading: _isLoading,
                loadingSemanticsLabel: 'Đang xử lý',
                onPressed: () => _showTapped(context, 'Phụ'),
              ),
              KitButton(
                label: 'Viền',
                variant: KitButtonVariant.outlined,
                isLoading: _isLoading,
                loadingSemanticsLabel: 'Đang xử lý',
                onPressed: () => _showTapped(context, 'Viền'),
              ),
              KitButton(
                label: 'Chữ',
                variant: KitButtonVariant.text,
                isLoading: _isLoading,
                loadingSemanticsLabel: 'Đang xử lý',
                onPressed: () => _showTapped(context, 'Chữ'),
              ),
            ],
          ),
          SizedBox(height: spacing.lg),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Đang tải'),
            value: _isLoading,
            onChanged: (value) => setState(() => _isLoading = value),
          ),
          SizedBox(height: spacing.lg),
          Text('Biểu tượng và vô hiệu', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              KitButton(
                label: 'Lưu thay đổi',
                icon: Icons.save,
                isLoading: _isLoading,
                loadingSemanticsLabel: 'Đang lưu thay đổi',
                onPressed: () => _showTapped(context, 'Lưu thay đổi'),
              ),
              const KitButton(label: 'Vô hiệu', onPressed: null),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Mở rộng toàn chiều ngang',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          KitButton(
            label: 'Tiếp tục',
            isExpanded: true,
            isLoading: _isLoading,
            loadingSemanticsLabel: 'Đang xử lý',
            onPressed: () => _showTapped(context, 'Tiếp tục'),
          ),
        ],
      ),
    );
  }
}
