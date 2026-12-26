import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitMoneyField].
class KitMoneyFieldPage extends StatefulWidget {
  const KitMoneyFieldPage({super.key});

  @override
  State<KitMoneyFieldPage> createState() => _KitMoneyFieldPageState();
}

class _KitMoneyFieldPageState extends State<KitMoneyFieldPage> {
  final _formKey = GlobalKey<FormState>();
  int? _currentAmount;
  int? _submittedAmount;

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _submittedAmount = _currentAmount);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitMoneyField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Biểu mẫu kiểm tra số tiền',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                KitMoneyField(
                  label: 'Số tiền chuyển',
                  hint: '0',
                  helperText: 'Tối thiểu 10.000 ₫.',
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá số tiền',
                  textInputAction: TextInputAction.done,
                  validator: (amount) {
                    if (amount == null || amount <= 0) {
                      return 'Vui lòng nhập số tiền lớn hơn 0.';
                    }
                    if (amount < 10000) {
                      return 'Số tiền tối thiểu là 10.000 ₫.';
                    }
                    return null;
                  },
                  onChanged: (amount) => _currentAmount = amount,
                  onSubmitted: (_) => _submit(),
                ),
                KitButton(label: 'Xác nhận số tiền', onPressed: _submit),
                if (_submittedAmount case final amount?)
                  Text('Đã xác nhận: ${amount.toVnd()}'),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Các trạng thái khác', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitMoneyField(
            initialAmount: 1250000,
            label: 'Đơn vị tiền tệ tuỳ chỉnh',
            currencySymbol: 'VND',
            showClearButton: true,
            clearSemanticsLabel: 'Xoá số tiền',
          ),
          SizedBox(height: spacing.md),
          const KitMoneyField(
            initialAmount: 5000,
            label: 'Trạng thái lỗi',
            errorText: 'Số tiền vượt quá hạn mức khả dụng.',
          ),
          SizedBox(height: spacing.md),
          const KitMoneyField(
            initialAmount: 500000,
            label: 'Chỉ đọc',
            readOnly: true,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá số tiền',
          ),
          SizedBox(height: spacing.md),
          const KitMoneyField(
            initialAmount: 250000,
            label: 'Vô hiệu',
            enabled: false,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá số tiền',
          ),
        ],
      ),
    );
  }
}
