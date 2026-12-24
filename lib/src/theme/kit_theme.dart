import 'package:material_ui/material_ui.dart';

import 'kit_tokens.dart';

/// Theme sáng và tối của flutter_kit, đã gắn đủ token trong `kit_tokens.dart`.
///
/// Widget của flutter_kit đọc token từ theme này. App dùng [ThemeData] khác thì
/// phải tự gắn các token đó vào [ThemeData.extensions].
abstract final class KitTheme {
  /// Màu gốc sinh ra cả hai [ColorScheme].
  static const _seedColor = Color(0xFF1565C0);

  static ThemeData light() => _build(Brightness.light, KitColors.light);

  static ThemeData dark() => _build(Brightness.dark, KitColors.dark);

  static ThemeData _build(Brightness brightness, KitColors colors) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        brightness: brightness,
      ),
      extensions: [
        colors,
        KitSpacing.standard,
        KitRadii.standard,
        KitDurations.standard,
        KitSprings.standard,
        KitBreakpoints.standard,
      ],
    );
  }
}
