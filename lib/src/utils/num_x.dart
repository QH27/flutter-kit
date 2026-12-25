/// Tiện ích định dạng số và tiền tệ cho [num].
extension KitNumX on num {
  static final _thousandsPattern = RegExp(r'\B(?=(\d{3})+(?!\d))');

  /// Định dạng số nguyên (hoặc số thực làm tròn) có dấu phân cách hàng nghìn.
  ///
  /// Ném [ArgumentError] nếu giá trị là `NaN` hoặc vô cực.
  String formatThousands({String separator = '.'}) {
    if (isNaN || isInfinite) {
      throw ArgumentError.value(this, 'value', 'Giá trị phải là số hữu hạn.');
    }
    final rounded = round();
    final isNegative = rounded < 0;
    final raw = rounded.toString();
    final digits = isNegative ? raw.substring(1) : raw;
    final formatted = digits.replaceAll(_thousandsPattern, separator);
    return isNegative ? '-$formatted' : formatted;
  }

  /// Định dạng số tiền Việt Nam theo chuẩn `150.000 ₫`.
  ///
  /// Ném [ArgumentError] nếu giá trị là `NaN` hoặc vô cực.
  String toVnd({String symbol = '₫'}) {
    final formatted = formatThousands();
    return symbol.isEmpty ? formatted : '$formatted $symbol';
  }
}
