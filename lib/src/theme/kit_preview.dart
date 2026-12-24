import 'package:flutter/widget_previews.dart';
import 'package:material_ui/material_ui.dart';

import 'kit_theme.dart';

/// Hiện một widget thành hai preview, sáng và tối, bọc bằng [KitTheme].
///
/// Đặt trên hàm công khai không tham số trong file `*_preview.dart`:
///
/// ```dart
/// @KitPreview(group: 'KitButton', name: 'chữ 2.0', textScaleFactor: 2)
/// Widget kitButtonLargeText() => KitButton(label: 'Lưu', onPressed: () {});
/// ```
final class KitPreview extends MultiPreview {
  const KitPreview({
    required this.group,
    required this.name,
    this.size,
    this.textScaleFactor,
  });

  /// Tên widget. Các preview cùng [group] nằm cạnh nhau.
  final String group;

  /// Trạng thái đang xem, ví dụ "loading".
  final String name;

  final Size? size;
  final double? textScaleFactor;

  @override
  List<Preview> get previews => [
    _preview(Brightness.light, 'sáng'),
    _preview(Brightness.dark, 'tối'),
  ];

  Preview _preview(Brightness brightness, String label) => Preview(
    group: group,
    name: '$name, $label',
    size: size,
    textScaleFactor: textScaleFactor,
    brightness: brightness,
    theme: _KitPreviewTheme.new,
  );
}

/// Chọn theme theo độ sáng của preview, nên nút sáng/tối của trình xem preview
/// vẫn dùng được.
final class _KitPreviewTheme extends PreviewThemeData {
  const _KitPreviewTheme();

  @override
  Widget apply(BuildContext context, Widget child) {
    return Theme(
      data: switch (MediaQuery.platformBrightnessOf(context)) {
        Brightness.light => KitTheme.light(),
        Brightness.dark => KitTheme.dark(),
      },
      // Cho preview nền và kiểu chữ của theme, thay cho nền của trình xem.
      child: Material(child: child),
    );
  }
}
