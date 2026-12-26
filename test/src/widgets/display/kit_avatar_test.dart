import 'dart:typed_data';

import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildHarness(
    Widget child, {
    ThemeData? theme,
    double textScale = 1.0,
  }) {
    return MaterialApp(
      theme: theme ?? KitTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  test('kitAvatarInitials xử lý rỗng, 1 từ, nhiều từ và Unicode', () {
    expect(kitAvatarInitials(''), '');
    expect(kitAvatarInitials('   '), '');
    expect(kitAvatarInitials('An'), 'A');
    expect(kitAvatarInitials('Nguyễn Văn An'), 'NA');
    expect(kitAvatarInitials('  trần   bình  '), 'TB');
    expect(kitAvatarInitials('đức'), 'Đ');
    expect(kitAvatarInitials('😀 Ngọc'), '😀N');
  });

  testWidgets('hiển thị đúng kích thước sm, md, lg, xl từ KitSpacing', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            KitAvatar(name: 'A', size: KitAvatarSize.sm),
            KitAvatar(name: 'B', size: KitAvatarSize.md),
            KitAvatar(name: 'C', size: KitAvatarSize.lg),
            KitAvatar(name: 'D', size: KitAvatarSize.xl),
          ],
        ),
      ),
    );

    final avatars = tester
        .widgetList<CircleAvatar>(find.byType(CircleAvatar))
        .toList();
    expect(avatars.map((avatar) => avatar.radius), [16, 20, 24, 32]);
  });

  testWidgets('hiển thị icon mặc định khi không có ảnh và tên rỗng', (
    tester,
  ) async {
    await tester.pumpWidget(buildHarness(const KitAvatar(name: '   ')));

    expect(find.byIcon(Icons.person_outline), findsOneWidget);
  });

  testWidgets(
    'giữ fallback chữ viết tắt và không lỗi khi image null hoặc lỗi',
    (tester) async {
      await tester.pumpWidget(buildHarness(const KitAvatar(name: 'Minh Anh')));

      final withoutImage = tester.widget<CircleAvatar>(
        find.byType(CircleAvatar),
      );
      expect(withoutImage.onForegroundImageError, isNull);
      expect(find.text('MA'), findsOneWidget);

      await tester.pumpWidget(
        buildHarness(
          KitAvatar(
            name: 'Minh Anh',
            image: MemoryImage(Uint8List(0)),
            semanticsLabel: 'Ảnh đại diện Minh Anh',
          ),
        ),
      );
      await tester.pump();

      final withImage = tester.widget<CircleAvatar>(find.byType(CircleAvatar));
      expect(withImage.onForegroundImageError, isNotNull);
      expect(find.text('MA'), findsOneWidget);
    },
  );

  testWidgets('avatar tương tác cỡ sm vẫn đạt vùng chạm >= 48 × 48 dp', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      buildHarness(
        KitAvatar(
          name: 'An',
          size: KitAvatarSize.sm,
          semanticsLabel: 'Hồ sơ An',
          onTap: () => tapped++,
        ),
      ),
    );

    final size = tester.getSize(find.byType(KitAvatar));
    expect(size.width, greaterThanOrEqualTo(kMinInteractiveDimension));
    expect(size.height, greaterThanOrEqualTo(kMinInteractiveDimension));

    await tester.tap(find.byType(KitAvatar));
    expect(tapped, 1);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(const KitAvatar(name: 'Ngọc Lan'), theme: theme),
      );

      final context = tester.element(find.byType(KitAvatar));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('NL'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        Wrap(
          spacing: 8,
          children: const [
            KitAvatar(name: 'Đức Minh', size: KitAvatarSize.sm),
            KitAvatar(name: 'Nguyễn Ánh', size: KitAvatarSize.md),
            KitAvatar(name: 'Hoàng Long', size: KitAvatarSize.lg),
            KitAvatar(name: 'Trần Phương', size: KitAvatarSize.xl),
          ],
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
