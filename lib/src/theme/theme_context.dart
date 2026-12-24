import 'package:material_ui/material_ui.dart';

import 'kit_tokens.dart';

/// Đọc token của theme từ [BuildContext], ví dụ `context.spacing.md`.
///
/// Token của flutter_kit thiếu trong [ThemeData] thì getter ném [StateError].
extension KitThemeContext on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  KitColors get colors => _token();

  KitSpacing get spacing => _token();

  KitRadii get radii => _token();

  KitBreakpoints get breakpoints => _token();

  /// Máy đang bật "Remove animations" (Android) hoặc "Reduce Motion" (iOS).
  ///
  /// [durations] và [springs] đã theo cờ này. Animation lặp thì tự đọc nó để
  /// dừng lại.
  bool get reduceMotion =>
      MediaQuery.disableAnimationsOf(this) || MediaQuery.reduceMotionOf(this);

  /// Là [KitDurations.instant] khi [reduceMotion] là `true`.
  KitDurations get durations {
    final KitDurations durations = _token();
    return reduceMotion ? KitDurations.instant : durations;
  }

  /// Là [KitSprings.instant] khi [reduceMotion] là `true`.
  KitSprings get springs {
    final KitSprings springs = _token();
    return reduceMotion ? KitSprings.instant : springs;
  }

  T _token<T extends ThemeExtension<T>>() {
    final token = Theme.of(this).extension<T>();
    if (token == null) {
      throw StateError(
        'ThemeData thiếu $T. Dùng KitTheme.light() hoặc KitTheme.dark() làm '
        'theme của app, hoặc thêm $T vào ThemeData.extensions.',
      );
    }
    return token;
  }
}
