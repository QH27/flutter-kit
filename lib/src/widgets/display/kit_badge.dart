import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Các sắc thái màu ngữ nghĩa của [KitBadge].
enum KitBadgeTone { error, primary, success, warning, neutral }

/// Huy hiệu hiển thị số lượng, nhãn ngắn hoặc chấm trạng thái theo Material 3.
class KitBadge extends StatelessWidget {
  const KitBadge({
    super.key,
    this.child,
    this.label,
    this.count,
    this.maxCount = 99,
    this.showZero = false,
    this.isDot = false,
    this.isVisible = true,
    this.tone = KitBadgeTone.error,
    this.alignment,
    this.offset,
    this.semanticsLabel,
  }) : assert(count == null || count >= 0, 'count không được âm.'),
       assert(maxCount > 0, 'maxCount phải lớn hơn 0.'),
       assert(
         !(label != null && count != null),
         'Không truyền đồng thời label và count.',
       ),
       assert(
         !(isDot && (label != null || count != null)),
         'Không truyền label hoặc count khi isDot là true.',
       );

  /// Widget gốc được gắn huy hiệu phủ lên trên (tùy chọn).
  final Widget? child;

  /// Nhãn chữ ngắn hiển thị trong huy hiệu.
  final String? label;

  /// Số lượng hiển thị trong huy hiệu, tự cắt thành `[maxCount]+` khi vượt ngưỡng.
  final int? count;

  /// Giá trị tối đa trước khi hiển thị dạng `+`.
  final int maxCount;

  /// Có hiển thị huy hiệu khi [count] bằng `0` hay không.
  final bool showZero;

  /// Hiển thị dạng chấm tròn nhỏ không chứa chữ.
  final bool isDot;

  /// Bật hoặc tắt hiển thị huy hiệu.
  final bool isVisible;

  /// Tông màu ngữ nghĩa của huy hiệu.
  final KitBadgeTone tone;

  /// Vị trí neo huy hiệu so với [child].
  final AlignmentGeometry? alignment;

  /// Độ dịch chuyển thêm so với vị trí [alignment].
  final Offset? offset;

  /// Nhãn ngữ nghĩa cho trình đọc màn hình.
  final String? semanticsLabel;

  (Color, Color) _resolveTone(BuildContext context) {
    final colorScheme = context.colorScheme;
    final colors = context.colors;
    return switch (tone) {
      KitBadgeTone.error => (colorScheme.error, colorScheme.onError),
      KitBadgeTone.primary => (colorScheme.primary, colorScheme.onPrimary),
      KitBadgeTone.success => (colors.success, colors.onSuccess),
      KitBadgeTone.warning => (colors.warning, colors.onWarning),
      KitBadgeTone.neutral => (
        colorScheme.surfaceContainerHighest,
        colorScheme.onSurfaceVariant,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final (backgroundColor, textColor) = _resolveTone(context);
    final effectiveVisible =
        isVisible &&
        (isDot || label != null || (count != null && (count != 0 || showZero)));

    final badge = switch (count) {
      final value? => Badge.count(
        count: value,
        maxCount: maxCount,
        isLabelVisible: effectiveVisible,
        backgroundColor: backgroundColor,
        textColor: textColor,
        alignment: alignment,
        offset: offset,
        child: child,
      ),
      null => Badge(
        label: switch (label) {
          final text? => Text(text),
          null => null,
        },
        isLabelVisible: effectiveVisible,
        backgroundColor: backgroundColor,
        textColor: textColor,
        alignment: alignment,
        offset: offset,
        child: child,
      ),
    };

    return switch (semanticsLabel) {
      final text? => Semantics(label: text, child: badge),
      null => badge,
    };
  }
}
