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

  testWidgets('bấm từng sao 1..5 gọi onChanged đúng giá trị nguyên', (
    tester,
  ) async {
    final selected = <int>[];
    await tester.pumpWidget(
      buildHarness(
        KitRating(
          value: 0,
          semanticsLabel: 'Đánh giá sản phẩm',
          onChanged: selected.add,
        ),
      ),
    );

    for (var i = 1; i <= 5; i++) {
      await tester.tap(find.byTooltip('$i/5'));
    }

    expect(selected, [1, 2, 3, 4, 5]);
  });

  testWidgets('chế độ chỉ đọc không có IconButton và gắn semantics readOnly', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitRating(value: 4, semanticsLabel: 'Đánh giá 4 trên 5 sao'),
      ),
    );

    expect(find.byType(IconButton), findsNothing);
    expect(
      tester.getSemantics(find.byType(KitRating)),
      matchesSemantics(label: 'Đánh giá 4 trên 5 sao', isReadOnly: true),
    );
  });

  testWidgets('giá trị 3.5 hiện 3 sao đầy, 1 nửa sao và 1 sao rỗng', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitRating(value: 3.5, semanticsLabel: 'Đánh giá 3.5 trên 5 sao'),
      ),
    );

    expect(find.byIcon(Icons.star_rounded), findsNWidgets(3));
    expect(find.byIcon(Icons.star_half_rounded), findsOneWidget);
    expect(find.byIcon(Icons.star_outline_rounded), findsOneWidget);

    final context = tester.element(find.byType(KitRating));
    final icons = tester.widgetList<Icon>(find.byType(Icon)).toList();
    expect(icons[0].color, context.colors.warning);
    expect(icons[3].color, context.colors.warning);
    expect(icons[4].color, context.colorScheme.outlineVariant);
  });

  test('assert khi value hoặc maxRating không hợp lệ', () {
    expect(
      () => KitRating(value: -0.5, semanticsLabel: 'Đánh giá'),
      throwsAssertionError,
    );
    expect(
      () => KitRating(value: 5.5, semanticsLabel: 'Đánh giá'),
      throwsAssertionError,
    );
    expect(
      () => KitRating(value: 0, maxRating: 0, semanticsLabel: 'Đánh giá'),
      throwsAssertionError,
    );
  });

  testWidgets('vùng chạm sao tương tác đạt tối thiểu 48 × 48 dp', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        KitRating(value: 3, semanticsLabel: 'Đánh giá', onChanged: (_) {}),
      ),
    );

    for (var i = 1; i <= 5; i++) {
      final size = tester.getSize(find.byTooltip('$i/5'));
      expect(size.width, greaterThanOrEqualTo(48));
      expect(size.height, greaterThanOrEqualTo(48));
    }
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitRating(value: 4, semanticsLabel: 'Đánh giá', onChanged: (_) {}),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitRating));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.byIcon(Icons.star_rounded), findsNWidgets(4));
      expect(find.byIcon(Icons.star_outline_rounded), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitRating(
          value: 5,
          maxRating: 10,
          semanticsLabel: 'Đánh giá 5 trên 10 sao',
          onChanged: (_) {},
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
