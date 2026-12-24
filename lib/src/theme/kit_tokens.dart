import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

/// Màu ngữ nghĩa mà [ColorScheme] không có.
///
/// Mỗi màu có bốn vai giống `error` của [ColorScheme]: màu chính, chữ trên màu
/// chính, nền nhạt và chữ trên nền nhạt.
class KitColors extends ThemeExtension<KitColors> {
  const KitColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
  });

  // Hai bộ màu dưới lấy từ ColorScheme.fromSeed với màu gốc 0xFF2E7D32 cho
  // success và 0xFFF9A825 cho warning.

  static const light = KitColors(
    success: Color(0xFF3C6939),
    onSuccess: Color(0xFFFFFFFF),
    successContainer: Color(0xFFBCF0B4),
    onSuccessContainer: Color(0xFF245024),
    warning: Color(0xFF815611),
    onWarning: Color(0xFFFFFFFF),
    warningContainer: Color(0xFFFFDDB5),
    onWarningContainer: Color(0xFF643F00),
  );

  static const dark = KitColors(
    success: Color(0xFFA1D39A),
    onSuccess: Color(0xFF0A390F),
    successContainer: Color(0xFF245024),
    onSuccessContainer: Color(0xFFBCF0B4),
    warning: Color(0xFFF6BC70),
    onWarning: Color(0xFF462B00),
    warningContainer: Color(0xFF643F00),
    onWarningContainer: Color(0xFFFFDDB5),
  );

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;

  @override
  KitColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
  }) {
    return KitColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
    );
  }

  @override
  KitColors lerp(KitColors? other, double t) {
    if (other == null) return this;
    return KitColors(
      success: _lerpColor(success, other.success, t),
      onSuccess: _lerpColor(onSuccess, other.onSuccess, t),
      successContainer: _lerpColor(successContainer, other.successContainer, t),
      onSuccessContainer: _lerpColor(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      ),
      warning: _lerpColor(warning, other.warning, t),
      onWarning: _lerpColor(onWarning, other.onWarning, t),
      warningContainer: _lerpColor(warningContainer, other.warningContainer, t),
      onWarningContainer: _lerpColor(
        onWarningContainer,
        other.onWarningContainer,
        t,
      ),
    );
  }
}

/// Khoảng cách giữa các widget và bên trong widget.
class KitSpacing extends ThemeExtension<KitSpacing> {
  const KitSpacing({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  });

  static const standard = KitSpacing(xs: 4, sm: 8, md: 16, lg: 24, xl: 32);

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;

  @override
  KitSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
  }) {
    return KitSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
    );
  }

  @override
  KitSpacing lerp(KitSpacing? other, double t) {
    if (other == null) return this;
    return KitSpacing(
      xs: _lerp(xs, other.xs, t),
      sm: _lerp(sm, other.sm, t),
      md: _lerp(md, other.md, t),
      lg: _lerp(lg, other.lg, t),
      xl: _lerp(xl, other.xl, t),
    );
  }
}

/// Bán kính bo góc, theo thang hình dạng của Material 3.
class KitRadii extends ThemeExtension<KitRadii> {
  const KitRadii({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  });

  static const standard = KitRadii(xs: 4, sm: 8, md: 12, lg: 16, xl: 28);

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;

  @override
  KitRadii copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
  }) {
    return KitRadii(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
    );
  }

  @override
  KitRadii lerp(KitRadii? other, double t) {
    if (other == null) return this;
    return KitRadii(
      xs: _lerp(xs, other.xs, t),
      sm: _lerp(sm, other.sm, t),
      md: _lerp(md, other.md, t),
      lg: _lerp(lg, other.lg, t),
      xl: _lerp(xl, other.xl, t),
    );
  }
}

/// Thời lượng của animation chạy theo thời gian.
///
/// Đọc qua `context.durations` để nhận [instant] khi máy bật giảm chuyển động.
class KitDurations extends ThemeExtension<KitDurations> {
  const KitDurations({
    required this.fast,
    required this.normal,
    required this.slow,
  });

  static const standard = KitDurations(
    fast: Durations.short3,
    normal: Durations.medium2,
    slow: Durations.long2,
  );

  /// Mọi animation tới ngay trạng thái cuối.
  static const instant = KitDurations(
    fast: Duration.zero,
    normal: Duration.zero,
    slow: Duration.zero,
  );

  final Duration fast;
  final Duration normal;
  final Duration slow;

  @override
  KitDurations copyWith({Duration? fast, Duration? normal, Duration? slow}) {
    return KitDurations(
      fast: fast ?? this.fast,
      normal: normal ?? this.normal,
      slow: slow ?? this.slow,
    );
  }

  @override
  KitDurations lerp(KitDurations? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// Spring của `motor` cho chuyển động có cảm giác vật lý.
///
/// Theo Material 3, phần tử nhỏ như nút dùng [fast], sheet dùng [normal], phần
/// tử phủ cả màn hình dùng [slow].
///
/// Đọc qua `context.springs` để nhận [instant] khi máy bật giảm chuyển động.
class KitSprings extends ThemeExtension<KitSprings> {
  const KitSprings({
    required this.fast,
    required this.normal,
    required this.slow,
  });

  static const standard = KitSprings(
    fast: MaterialSpringMotion.expressiveSpatialFast(),
    normal: MaterialSpringMotion.expressiveSpatialDefault(),
    slow: MaterialSpringMotion.expressiveSpatialSlow(),
  );

  /// Mọi chuyển động tới ngay đích.
  static const instant = KitSprings(
    fast: Motion.instant(),
    normal: Motion.instant(),
    slow: Motion.instant(),
  );

  final Motion fast;
  final Motion normal;
  final Motion slow;

  @override
  KitSprings copyWith({Motion? fast, Motion? normal, Motion? slow}) {
    return KitSprings(
      fast: fast ?? this.fast,
      normal: normal ?? this.normal,
      slow: slow ?? this.slow,
    );
  }

  @override
  KitSprings lerp(KitSprings? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// Bề rộng cửa sổ nhỏ nhất của từng cỡ màn hình, theo Material 3.
///
/// Hẹp hơn [medium] là điện thoại dựng dọc.
class KitBreakpoints extends ThemeExtension<KitBreakpoints> {
  const KitBreakpoints({required this.medium, required this.expanded});

  static const standard = KitBreakpoints(medium: 600, expanded: 840);

  final double medium;
  final double expanded;

  @override
  KitBreakpoints copyWith({double? medium, double? expanded}) {
    return KitBreakpoints(
      medium: medium ?? this.medium,
      expanded: expanded ?? this.expanded,
    );
  }

  @override
  KitBreakpoints lerp(KitBreakpoints? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

// `lerpDouble` và `Color.lerp` của Flutter nhận null nên trả kiểu nullable. Token
// luôn có giá trị, nên hai hàm dưới giữ kiểu không null.

double _lerp(double a, double b, double t) => a * (1 - t) + b * t;

Color _lerpColor(Color a, Color b, double t) => Color.from(
  alpha: _lerp(a.a, b.a, t),
  red: _lerp(a.r, b.r, t),
  green: _lerp(a.g, b.g, t),
  blue: _lerp(a.b, b.b, t),
);
