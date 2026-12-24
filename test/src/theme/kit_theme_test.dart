import 'dart:math' as math;

import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('light và dark khác độ sáng và khác màu ngữ nghĩa', () {
    expect(KitTheme.light().brightness, Brightness.light);
    expect(KitTheme.light().extension<KitColors>(), same(KitColors.light));
    expect(KitTheme.dark().brightness, Brightness.dark);
    expect(KitTheme.dark().extension<KitColors>(), same(KitColors.dark));
  });

  // MaterialApp chạy animation đổi theme mỗi khi nhận một theme khác theme cũ.
  test('gọi lại cho ra theme bằng theme cũ', () {
    expect(KitTheme.light(), KitTheme.light());
    expect(KitTheme.dark(), KitTheme.dark());
  });

  for (final (name, theme) in [
    ('light', KitTheme.light()),
    ('dark', KitTheme.dark()),
  ]) {
    test('$name: chữ trên màu ngữ nghĩa đạt tương phản WCAG AA', () {
      final colors = theme.extension<KitColors>();

      expect(colors, isNotNull);
      if (colors == null) return;
      final pairs = {
        'success': (colors.success, colors.onSuccess),
        'successContainer': (
          colors.successContainer,
          colors.onSuccessContainer,
        ),
        'warning': (colors.warning, colors.onWarning),
        'warningContainer': (
          colors.warningContainer,
          colors.onWarningContainer,
        ),
      };
      for (final MapEntry(key: role, value: (background, text))
          in pairs.entries) {
        expect(
          _contrast(background, text),
          greaterThanOrEqualTo(4.5),
          reason: role,
        );
      }
    });
  }
}

/// Tỉ lệ tương phản theo WCAG 2, từ 1 tới 21.
double _contrast(Color a, Color b) {
  final (la, lb) = (a.computeLuminance(), b.computeLuminance());
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}
