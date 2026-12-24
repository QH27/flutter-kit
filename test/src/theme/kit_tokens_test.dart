import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

void main() {
  /// Mọi giá trị của một token, theo thứ tự khai báo.
  List<Object> values(Object token) => switch (token) {
    KitColors() => [
      token.success,
      token.onSuccess,
      token.successContainer,
      token.onSuccessContainer,
      token.warning,
      token.onWarning,
      token.warningContainer,
      token.onWarningContainer,
    ],
    KitSpacing() => [token.xs, token.sm, token.md, token.lg, token.xl],
    KitRadii() => [token.xs, token.sm, token.md, token.lg, token.xl],
    KitDurations() => [token.fast, token.normal, token.slow],
    KitSprings() => [token.fast, token.normal, token.slow],
    KitBreakpoints() => [token.medium, token.expanded],
    _ => throw ArgumentError.value(token, 'token', 'không phải token'),
  };

  const spacing = KitSpacing(xs: 1, sm: 2, md: 3, lg: 4, xl: 5);
  const radii = KitRadii(xs: 1, sm: 2, md: 3, lg: 4, xl: 5);
  const durations = KitDurations(
    fast: Duration(seconds: 1),
    normal: Duration(seconds: 2),
    slow: Duration(seconds: 3),
  );
  const springs = KitSprings(
    fast: Motion.linear(Duration(seconds: 1)),
    normal: Motion.linear(Duration(seconds: 2)),
    slow: Motion.linear(Duration(seconds: 3)),
  );
  const breakpoints = KitBreakpoints(medium: 1, expanded: 2);

  group('lerp', () {
    final pairs = <(ThemeExtension<dynamic>, ThemeExtension<dynamic>)>[
      (KitColors.light, KitColors.dark),
      (KitSpacing.standard, spacing),
      (KitRadii.standard, radii),
      (KitDurations.standard, durations),
      (KitSprings.standard, springs),
      (KitBreakpoints.standard, breakpoints),
    ];

    for (final (from, to) in pairs) {
      test('${from.runtimeType}: đi từ theme cũ tới theme mới', () {
        expect(values(from.lerp(to, 0)), values(from));
        expect(values(from.lerp(to, 1)), values(to));
      });

      test('${from.runtimeType}: theme mới không có token thì giữ nguyên', () {
        expect(from.lerp(null, 0.5), same(from));
      });
    }

    test('KitColors và KitSpacing đổi dần ở giữa', () {
      final black = KitColors.light.copyWith(success: const Color(0xFF000000));
      final white = KitColors.light.copyWith(success: const Color(0xFFFFFFFF));

      expect(
        black.lerp(white, 0.5).success,
        isSameColorAs(const Color(0xFF808080)),
      );
      expect(KitSpacing.standard.lerp(spacing, 0.5).xl, 18.5);
    });
  });

  group('copyWith', () {
    test('đủ tham số thì thay hết giá trị', () {
      const dark = KitColors.dark;

      expect(
        values(
          KitColors.light.copyWith(
            success: dark.success,
            onSuccess: dark.onSuccess,
            successContainer: dark.successContainer,
            onSuccessContainer: dark.onSuccessContainer,
            warning: dark.warning,
            onWarning: dark.onWarning,
            warningContainer: dark.warningContainer,
            onWarningContainer: dark.onWarningContainer,
          ),
        ),
        values(dark),
      );
      expect(
        values(KitSpacing.standard.copyWith(xs: 1, sm: 2, md: 3, lg: 4, xl: 5)),
        values(spacing),
      );
      expect(
        values(KitRadii.standard.copyWith(xs: 1, sm: 2, md: 3, lg: 4, xl: 5)),
        values(radii),
      );
      expect(
        values(
          KitDurations.standard.copyWith(
            fast: durations.fast,
            normal: durations.normal,
            slow: durations.slow,
          ),
        ),
        values(durations),
      );
      expect(
        values(
          KitSprings.standard.copyWith(
            fast: springs.fast,
            normal: springs.normal,
            slow: springs.slow,
          ),
        ),
        values(springs),
      );
      expect(
        values(KitBreakpoints.standard.copyWith(medium: 1, expanded: 2)),
        values(breakpoints),
      );
    });

    test('không có tham số thì giữ hết giá trị', () {
      for (final token in <ThemeExtension<dynamic>>[
        KitColors.light,
        KitSpacing.standard,
        KitRadii.standard,
        KitDurations.standard,
        KitSprings.standard,
        KitBreakpoints.standard,
      ]) {
        expect(values(token.copyWith()), values(token));
      }
    });
  });
}
