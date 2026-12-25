import 'package:flutter/widgets.dart';

/// Lối tắt đọc kích thước và vùng đệm màn hình từ [BuildContext].
///
/// Token theme và cờ giảm chuyển động đọc qua `KitThemeContext`.
extension KitContextX on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);

  double get screenWidth => screenSize.width;

  double get screenHeight => screenSize.height;

  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);

  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  Orientation get orientation => MediaQuery.orientationOf(this);
}
