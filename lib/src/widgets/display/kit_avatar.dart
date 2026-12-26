import 'package:material_ui/material_ui.dart';

import '../../theme/kit_tokens.dart';
import '../../theme/theme_context.dart';

/// Các kích thước chuẩn của [KitAvatar] tính từ `context.spacing`.
enum KitAvatarSize { sm, md, lg, xl }

/// Trích xuất tối đa 2 ký tự viết tắt in hoa từ họ tên [name].
///
/// Chuỗi rỗng hoặc toàn khoảng trắng trả về `''`; tên có 1 từ trả về ký tự đầu;
/// tên có từ 2 từ trở lên trả về ký tự đầu của từ đầu và từ cuối.
String kitAvatarInitials(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return '';

  final words = trimmed.split(RegExp(r'\s+'));
  final first = _firstChar(words.first);
  if (words.length == 1) return first.toUpperCase();

  final last = _firstChar(words.last);
  return '$first$last'.toUpperCase();
}

String _firstChar(String word) {
  final iterator = word.runes.iterator;
  if (!iterator.moveNext()) return '';
  return String.fromCharCode(iterator.current);
}

/// Ảnh đại diện hình tròn với fallback chữ viết tắt hoặc biểu tượng.
class KitAvatar extends StatelessWidget {
  const KitAvatar({
    super.key,
    this.image,
    this.name,
    this.icon,
    this.size = KitAvatarSize.md,
    this.backgroundColor,
    this.foregroundColor,
    this.semanticsLabel,
    this.onTap,
  });

  /// Ảnh đại diện ưu tiên hiển thị.
  final ImageProvider? image;

  /// Tên người dùng dùng để tạo chữ viết tắt fallback khi không có ảnh.
  final String? name;

  /// Biểu tượng fallback khi không có cả [image] lẫn [name].
  final IconData? icon;

  /// Kích thước hình tròn đại diện.
  final KitAvatarSize size;

  /// Màu nền tùy chỉnh, mặc định dùng `colorScheme.primaryContainer`.
  final Color? backgroundColor;

  /// Màu chữ hoặc biểu tượng fallback, mặc định dùng `colorScheme.onPrimaryContainer`.
  final Color? foregroundColor;

  /// Nhãn ngữ nghĩa cho trình đọc màn hình.
  final String? semanticsLabel;

  /// Callback khi người dùng chạm vào avatar.
  final VoidCallback? onTap;

  double _resolveDiameter(KitSpacing spacing) => switch (size) {
    KitAvatarSize.sm => spacing.xl,
    KitAvatarSize.md => spacing.lg + spacing.md,
    KitAvatarSize.lg => spacing.xl + spacing.md,
    KitAvatarSize.xl => spacing.xl * 2,
  };

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final diameter = _resolveDiameter(spacing);
    final initials = switch (name) {
      final value? => kitAvatarInitials(value),
      null => '',
    };

    final Widget fallbackChild = initials.isNotEmpty
        ? Padding(
            padding: EdgeInsets.all(spacing.xs),
            child: FittedBox(fit: BoxFit.scaleDown, child: Text(initials)),
          )
        : Icon(icon ?? Icons.person_outline, size: diameter / 2);

    Widget avatar = CircleAvatar(
      radius: diameter / 2,
      backgroundColor: backgroundColor ?? colorScheme.primaryContainer,
      foregroundColor: foregroundColor ?? colorScheme.onPrimaryContainer,
      foregroundImage: image,
      onForegroundImageError: image != null ? (_, _) {} : null,
      child: fallbackChild,
    );

    if (onTap != null) {
      avatar = InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: kMinInteractiveDimension,
            minHeight: kMinInteractiveDimension,
          ),
          child: Center(widthFactor: 1, heightFactor: 1, child: avatar),
        ),
      );
    }

    return Semantics(
      label: semanticsLabel,
      image: image != null,
      button: onTap != null,
      child: avatar,
    );
  }
}
