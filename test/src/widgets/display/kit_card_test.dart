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

  testWidgets('3 biến thể hiển thị đúng widget Card tương ứng', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            KitCard(child: Text('Elevated')),
            KitCard(variant: KitCardVariant.filled, child: Text('Filled')),
            KitCard(variant: KitCardVariant.outlined, child: Text('Outlined')),
          ],
        ),
      ),
    );

    final cards = tester.widgetList<Card>(find.byType(Card)).toList();
    expect(cards, hasLength(3));
    expect(find.text('Elevated'), findsOneWidget);
    expect(find.text('Filled'), findsOneWidget);
    expect(find.text('Outlined'), findsOneWidget);

    final outlinedShape = cards[2].shape as RoundedRectangleBorder;
    expect(outlinedShape.side.style, BorderStyle.solid);
  });

  testWidgets('gọi onTap và onLongPress khi enabled là true', (tester) async {
    var tapped = 0;
    var longPressed = 0;

    await tester.pumpWidget(
      buildHarness(
        KitCard(
          semanticsLabel: 'Thẻ chi tiết',
          onTap: () => tapped++,
          onLongPress: () => longPressed++,
          child: const Text('Nội dung'),
        ),
      ),
    );

    await tester.tap(find.byType(KitCard));
    await tester.longPress(find.byType(KitCard));
    expect(tapped, 1);
    expect(longPressed, 1);
    expect(find.bySemanticsLabel(RegExp('Thẻ chi tiết')), findsOneWidget);
  });

  testWidgets('chặn tương tác và làm mờ khi enabled là false', (tester) async {
    var tapped = 0;
    var longPressed = 0;

    await tester.pumpWidget(
      buildHarness(
        KitCard(
          enabled: false,
          semanticsLabel: 'Thẻ vô hiệu',
          onTap: () => tapped++,
          onLongPress: () => longPressed++,
          child: const Text('Không khả dụng'),
        ),
      ),
    );

    await tester.tap(find.byType(KitCard));
    await tester.longPress(find.byType(KitCard));
    expect(tapped, 0);
    expect(longPressed, 0);

    final opacity = tester.widget<Opacity>(find.byType(Opacity));
    expect(opacity.opacity, lessThan(1));
  });

  testWidgets('áp dụng màu nền, màu viền, padding và borderRadius tùy chỉnh', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        Builder(
          builder: (context) => KitCard(
            variant: KitCardVariant.outlined,
            backgroundColor: context.colorScheme.secondaryContainer,
            borderColor: context.colorScheme.primary,
            borderRadius: context.radii.xl,
            padding: EdgeInsets.all(context.spacing.lg),
            child: const Text('Tùy chỉnh'),
          ),
        ),
      ),
    );

    final context = tester.element(find.byType(KitCard));
    final card = tester.widget<Card>(find.byType(Card));
    expect(card.color, context.colorScheme.secondaryContainer);
    final shape = card.shape as RoundedRectangleBorder;
    expect(shape.side.color, context.colorScheme.primary);
    expect(shape.borderRadius, BorderRadius.circular(context.radii.xl));
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitCard(
            variant: KitCardVariant.outlined,
            child: Text('Nội dung'),
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitCard));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Nội dung'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        Padding(
          padding: const EdgeInsets.all(16),
          child: KitCard(
            variant: KitCardVariant.filled,
            onTap: () {},
            child: const Text(
              'Thông tin đơn hàng dài nhiều dòng để kiểm tra không tràn giao diện',
            ),
          ),
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
