import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [showKitSelectSheet], [showKitMultiSelectSheet] và [KitSelectField].
class KitSelectSheetPage extends StatefulWidget {
  const KitSelectSheetPage({super.key});

  @override
  State<KitSelectSheetPage> createState() => _KitSelectSheetPageState();
}

class _KitSelectSheetPageState extends State<KitSelectSheetPage> {
  static const _cityOptions = [
    KitSelectOption(
      value: 'hn',
      label: 'Hà Nội',
      subtitle: 'Miền Bắc',
      leading: Icon(Icons.location_city_outlined),
    ),
    KitSelectOption(
      value: 'hp',
      label: 'Hải Phòng',
      subtitle: 'Thành phố cảng',
      leading: Icon(Icons.directions_boat_outlined),
    ),
    KitSelectOption(
      value: 'dn',
      label: 'Đà Nẵng',
      subtitle: 'Miền Trung',
      leading: Icon(Icons.beach_access_outlined),
    ),
    KitSelectOption(
      value: 'hcm',
      label: 'TP. Hồ Chí Minh',
      subtitle: 'Miền Nam',
      leading: Icon(Icons.apartment_outlined),
    ),
    KitSelectOption(
      value: 'pq',
      label: 'Phú Quốc',
      subtitle: 'Đang tạm ngưng giao hàng',
      leading: Icon(Icons.block_outlined),
      enabled: false,
    ),
  ];

  static const _tagOptions = [
    KitSelectOption(value: 'urgent', label: 'Giao hoả tốc'),
    KitSelectOption(value: 'fragile', label: 'Hàng dễ vỡ'),
    KitSelectOption(value: 'call', label: 'Gọi trước khi giao'),
    KitSelectOption(value: 'weekend', label: 'Nhận cuối tuần'),
    KitSelectOption(
      value: 'cod',
      label: 'Thu hộ COD (tạm khoá)',
      enabled: false,
    ),
  ];

  final _formKey = GlobalKey<FormState>();
  String? _selectedCity;
  List<String> _selectedTags = const ['urgent'];
  String? _quickPickedCity = 'hn';
  String _submittedSummary = '';

  Future<void> _openSingleSheet() async {
    final result = await showKitSelectSheet<String>(
      context: context,
      title: 'Chọn tỉnh / thành phố',
      options: _cityOptions,
      selectedValue: _quickPickedCity,
      searchable: true,
      searchHintText: 'Tìm theo tên hoặc vùng...',
      clearSemanticsLabel: 'Xoá từ khoá',
      emptyTitle: 'Không tìm thấy tỉnh / thành phố',
    );
    if (!mounted || result == null) return;
    setState(() => _quickPickedCity = result);
  }

  Future<void> _openMultiSheet() async {
    final result = await showKitMultiSelectSheet<String>(
      context: context,
      title: 'Tuỳ chọn giao hàng',
      options: _tagOptions,
      selectedValues: _selectedTags,
      confirmLabel: 'Xác nhận lựa chọn',
      searchable: true,
      searchHintText: 'Tìm tuỳ chọn...',
      clearSemanticsLabel: 'Xoá từ khoá',
      emptyTitle: 'Không có tuỳ chọn phù hợp',
    );
    if (!mounted || result == null) return;
    setState(() => _selectedTags = result);
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _submittedSummary = 'Đã chọn mã: $_selectedCity');
    }
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitSelectSheet',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Mở sheet chọn một hoặc nhiều mục',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              KitButton(
                label: 'Chọn một mục (có tìm kiếm)',
                onPressed: _openSingleSheet,
              ),
              KitButton(
                label: 'Chọn nhiều mục',
                variant: KitButtonVariant.secondary,
                onPressed: _openMultiSheet,
              ),
            ],
          ),
          SizedBox(height: spacing.sm),
          Text('Kết quả chọn một: ${_quickPickedCity ?? "Chưa chọn"}'),
          Text(
            'Kết quả chọn nhiều: ${_selectedTags.isEmpty ? "Trống" : _selectedTags.join(", ")}',
          ),
          SizedBox(height: spacing.lg),
          Text(
            'KitSelectField trong Form',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                KitSelectField<String>(
                  value: _selectedCity,
                  label: 'Tỉnh / thành phố',
                  hint: 'Chạm để chọn nơi nhận',
                  helperText: 'Hỗ trợ tìm kiếm tiếng Việt không dấu.',
                  prefixIcon: const Icon(Icons.place_outlined),
                  searchable: true,
                  searchHintText: 'Nhập tên tỉnh / thành...',
                  clearSemanticsLabel: 'Xoá từ khoá',
                  emptyTitle: 'Không tìm thấy kết quả',
                  options: _cityOptions,
                  validator: (value) =>
                      value == null ? 'Vui lòng chọn tỉnh / thành phố.' : null,
                  onChanged: (value) => setState(() => _selectedCity = value),
                ),
                KitButton(label: 'Kiểm tra biểu mẫu', onPressed: _submitForm),
                if (_submittedSummary.isNotEmpty) Text(_submittedSummary),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Trạng thái lỗi và vô hiệu',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          KitSelectField<String>(
            label: 'Trạng thái lỗi',
            hint: 'Chưa chọn mục nào',
            errorText: 'Lựa chọn bắt buộc trước khi tiếp tục.',
            options: _cityOptions,
            onChanged: (_) {},
          ),
          SizedBox(height: spacing.md),
          KitSelectField<String>(
            value: 'dn',
            label: 'Vô hiệu',
            enabled: false,
            options: _cityOptions,
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }
}
