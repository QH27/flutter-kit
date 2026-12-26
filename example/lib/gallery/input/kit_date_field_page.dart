import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitDateField] và [KitDateRangeField].
class KitDateFieldPage extends StatefulWidget {
  const KitDateFieldPage({super.key});

  @override
  State<KitDateFieldPage> createState() => _KitDateFieldPageState();
}

class _KitDateFieldPageState extends State<KitDateFieldPage> {
  static final _firstDate = DateTime(2020);
  static final _lastDate = DateTime(2030, 12, 31);

  final _formKey = GlobalKey<FormState>();
  DateTime? _birthDate;
  DateTime? _customFormattedDate = DateTime(2026, 12, 25);
  DateTimeRange? _tripRange = DateTimeRange(
    start: DateTime(2026, 12, 20),
    end: DateTime(2026, 12, 26),
  );
  String _submittedText = '';

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _submittedText = 'Ngày chọn: $_birthDate | Khoảng: $_tripRange';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitDateField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Biểu mẫu chọn ngày và khoảng ngày',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                KitDateField(
                  value: _birthDate,
                  firstDate: _firstDate,
                  lastDate: _lastDate,
                  label: 'Ngày nhận hàng',
                  hint: 'dd/MM/yyyy',
                  helperText: 'Chọn ngày trong giai đoạn 2020 – 2030.',
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá ngày nhận hàng',
                  validator: (value) =>
                      value == null ? 'Vui lòng chọn ngày nhận hàng.' : null,
                  onChanged: (value) => setState(() => _birthDate = value),
                ),
                KitDateRangeField(
                  value: _tripRange,
                  firstDate: _firstDate,
                  lastDate: _lastDate,
                  label: 'Khoảng thời gian áp dụng',
                  hint: 'Từ ngày - Đến ngày',
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá khoảng thời gian',
                  validator: (value) =>
                      value == null ? 'Vui lòng chọn khoảng thời gian.' : null,
                  onChanged: (value) => setState(() => _tripRange = value),
                ),
                KitButton(label: 'Kiểm tra biểu mẫu', onPressed: _submit),
                if (_submittedText.isNotEmpty) Text(_submittedText),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Định dạng tuỳ chỉnh', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitDateField(
            value: _customFormattedDate,
            firstDate: _firstDate,
            lastDate: _lastDate,
            label: 'Định dạng ISO (yyyy-MM-dd)',
            formatDate: (date) {
              final y = date.year.toString().padLeft(4, '0');
              final m = date.month.toString().padLeft(2, '0');
              final d = date.day.toString().padLeft(2, '0');
              return '$y-$m-$d';
            },
            showClearButton: true,
            clearSemanticsLabel: 'Xoá ngày',
            onChanged: (value) => setState(() => _customFormattedDate = value),
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Trạng thái lỗi và vô hiệu',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          KitDateField(
            firstDate: _firstDate,
            lastDate: _lastDate,
            label: 'Trạng thái lỗi',
            hint: 'dd/MM/yyyy',
            errorText: 'Ngày không hợp lệ hoặc đã hết hạn.',
            onChanged: (_) {},
          ),
          SizedBox(height: spacing.md),
          KitDateField(
            value: DateTime(2026, 1, 15),
            firstDate: _firstDate,
            lastDate: _lastDate,
            label: 'Vô hiệu',
            enabled: false,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá ngày',
            onChanged: (_) {},
          ),
          SizedBox(height: spacing.md),
          KitDateRangeField(
            value: DateTimeRange(
              start: DateTime(2026, 3, 1),
              end: DateTime(2026, 3, 10),
            ),
            firstDate: _firstDate,
            lastDate: _lastDate,
            label: 'Khoảng ngày vô hiệu',
            enabled: false,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá khoảng ngày',
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }
}
