import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Các biến thể chip theo Material 3 của [KitChip].
enum KitChipVariant { action, filter, choice, input }

/// Thẻ chip nhỏ gọn cho hành động, lọc, chọn một hoặc nhập liệu theo Material 3.
class KitChip extends StatelessWidget {
  /// Tạo chip thực hiện hành động nhanh.
  const KitChip.action({
    super.key,
    required this.label,
    this.avatar,
    this.onPressed,
    this.enabled = true,
    this.tooltip,
  }) : variant = KitChipVariant.action,
       selected = false,
       onSelected = null,
       onDeleted = null,
       deleteButtonTooltipMessage = null,
       showCheckmark = true;

  /// Tạo chip bật/tắt dùng cho bộ lọc nhiều lựa chọn.
  const KitChip.filter({
    super.key,
    required this.label,
    this.avatar,
    required this.selected,
    required this.onSelected,
    this.enabled = true,
    this.showCheckmark = true,
    this.tooltip,
  }) : variant = KitChipVariant.filter,
       onPressed = null,
       onDeleted = null,
       deleteButtonTooltipMessage = null;

  /// Tạo chip chọn một phương án trong nhóm lựa chọn.
  const KitChip.choice({
    super.key,
    required this.label,
    this.avatar,
    required this.selected,
    required this.onSelected,
    this.enabled = true,
    this.showCheckmark = true,
    this.tooltip,
  }) : variant = KitChipVariant.choice,
       onPressed = null,
       onDeleted = null,
       deleteButtonTooltipMessage = null;

  /// Tạo chip biểu diễn thực thể nhập liệu, hỗ trợ chọn và xóa.
  const KitChip.input({
    super.key,
    required this.label,
    this.avatar,
    this.selected = false,
    this.onPressed,
    this.onSelected,
    this.onDeleted,
    this.deleteButtonTooltipMessage,
    this.enabled = true,
    this.tooltip,
  }) : assert(
         onPressed == null || onSelected == null,
         'Không truyền đồng thời onPressed và onSelected.',
       ),
       variant = KitChipVariant.input,
       showCheckmark = true;

  /// Biến thể chip được khởi tạo.
  final KitChipVariant variant;

  /// Nhãn chữ hiển thị trên chip.
  final String label;

  /// Widget đặt ở đầu chip (thường là icon hoặc avatar nhỏ).
  final Widget? avatar;

  /// Trạng thái đang được chọn (dùng cho filter, choice, input).
  final bool selected;

  /// Callback khi chạm chip dạng action hoặc input.
  final VoidCallback? onPressed;

  /// Callback khi thay đổi trạng thái chọn.
  final ValueChanged<bool>? onSelected;

  /// Callback khi bấm nút xóa trên chip input.
  final VoidCallback? onDeleted;

  /// Chú thích nút xóa trên chip input.
  final String? deleteButtonTooltipMessage;

  /// Cho phép tương tác hay đang vô hiệu hóa.
  final bool enabled;

  /// Hiển thị dấu tích khi chip được chọn.
  final bool showCheckmark;

  /// Chú thích khi nhấn giữ hoặc di chuột vào chip.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(context.radii.sm),
    );
    final labelWidget = Text(label);

    return switch (variant) {
      KitChipVariant.action => ActionChip(
        avatar: avatar,
        label: labelWidget,
        onPressed: enabled ? onPressed : null,
        tooltip: tooltip,
        shape: shape,
      ),
      KitChipVariant.filter => FilterChip(
        avatar: avatar,
        label: labelWidget,
        selected: selected,
        onSelected: enabled ? onSelected : null,
        showCheckmark: showCheckmark,
        tooltip: tooltip,
        shape: shape,
      ),
      KitChipVariant.choice => ChoiceChip(
        avatar: avatar,
        label: labelWidget,
        selected: selected,
        onSelected: enabled ? onSelected : null,
        showCheckmark: showCheckmark,
        tooltip: tooltip,
        shape: shape,
      ),
      KitChipVariant.input => InputChip(
        avatar: avatar,
        label: labelWidget,
        selected: selected,
        isEnabled: enabled,
        onPressed: enabled ? onPressed : null,
        onSelected: enabled ? onSelected : null,
        onDeleted: onDeleted,
        deleteButtonTooltipMessage: deleteButtonTooltipMessage,
        tooltip: tooltip,
        shape: shape,
      ),
    };
  }
}
