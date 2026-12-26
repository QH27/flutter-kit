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

  testWidgets('tăng và giảm gọi onChanged đúng giá trị', (tester) async {
    final values = <int>[];
    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 5,
          onChanged: values.add,
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    await tester.tap(find.byTooltip('Giảm'));
    await tester.tap(find.byTooltip('Tăng'));

    expect(values, [4, 6]);
  });

  testWidgets('kẹp giá trị trong [min, max] khi dùng step tuỳ chỉnh', (
    tester,
  ) async {
    final values = <int>[];
    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 2,
          min: 0,
          max: 10,
          step: 5,
          onChanged: values.add,
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    await tester.tap(find.byTooltip('Giảm'));
    expect(values, [0]);

    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 8,
          min: 0,
          max: 10,
          step: 5,
          onChanged: values.add,
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    await tester.tap(find.byTooltip('Tăng'));
    expect(values, [0, 10]);
  });

  testWidgets('vô hiệu nút giảm ở min và nút tăng ở max', (tester) async {
    var calls = 0;
    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 0,
          min: 0,
          max: 5,
          onChanged: (_) => calls++,
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    final buttonsAtMin = tester
        .widgetList<IconButton>(find.byType(IconButton))
        .toList();
    expect(buttonsAtMin[0].onPressed, isNull);
    expect(buttonsAtMin[1].onPressed, isNotNull);

    await tester.tap(find.byTooltip('Giảm'));
    expect(calls, 0);

    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 5,
          min: 0,
          max: 5,
          onChanged: (_) => calls++,
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    final buttonsAtMax = tester
        .widgetList<IconButton>(find.byType(IconButton))
        .toList();
    expect(buttonsAtMax[0].onPressed, isNotNull);
    expect(buttonsAtMax[1].onPressed, isNull);

    await tester.tap(find.byTooltip('Tăng'));
    expect(calls, 0);
  });

  testWidgets('enabled: false và onChanged: null đều vô hiệu cả hai nút', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 3,
          enabled: false,
          onChanged: (_) {},
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    for (final button in tester.widgetList<IconButton>(
      find.byType(IconButton),
    )) {
      expect(button.onPressed, isNull);
    }

    await tester.pumpWidget(
      buildHarness(
        const KitQuantityStepper(
          value: 3,
          onChanged: null,
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    for (final button in tester.widgetList<IconButton>(
      find.byType(IconButton),
    )) {
      expect(button.onPressed, isNull);
    }
  });

  test('assert khi min > max hoặc step <= 0', () {
    expect(
      () => KitQuantityStepper(
        value: 5,
        min: 10,
        max: 5,
        onChanged: (_) {},
        decrementSemanticsLabel: 'Giảm',
        incrementSemanticsLabel: 'Tăng',
      ),
      throwsAssertionError,
    );
    expect(
      () => KitQuantityStepper(
        value: 5,
        step: 0,
        onChanged: (_) {},
        decrementSemanticsLabel: 'Giảm',
        incrementSemanticsLabel: 'Tăng',
      ),
      throwsAssertionError,
    );
  });

  testWidgets('vùng chạm hai nút đạt tối thiểu 48 × 48 dp', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 3,
          onChanged: (_) {},
          decrementSemanticsLabel: 'Giảm',
          incrementSemanticsLabel: 'Tăng',
        ),
      ),
    );

    for (final finder in [find.byTooltip('Giảm'), find.byTooltip('Tăng')]) {
      final size = tester.getSize(finder);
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
          KitQuantityStepper(
            value: 4,
            onChanged: (_) {},
            decrementSemanticsLabel: 'Giảm',
            incrementSemanticsLabel: 'Tăng',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitQuantityStepper));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('4'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitQuantityStepper(
          value: 99,
          onChanged: (_) {},
          decrementSemanticsLabel: 'Giảm số lượng',
          incrementSemanticsLabel: 'Tăng số lượng',
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
