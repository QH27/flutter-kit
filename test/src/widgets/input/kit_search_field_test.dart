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
        child: Scaffold(
          body: Center(
            child: Padding(padding: const EdgeInsets.all(16), child: child),
          ),
        ),
      ),
    );
  }

  testWidgets('gọi onChanged ngay lập tức khi không đặt debounceDuration', (
    tester,
  ) async {
    final values = <String>[];
    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
          onChanged: values.add,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'flutter');
    expect(values, ['flutter']);
  });

  testWidgets('debounceDuration trì hoãn và chỉ gọi onChanged một lần', (
    tester,
  ) async {
    final values = <String>[];
    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
          debounceDuration: const Duration(milliseconds: 300),
          onChanged: values.add,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'f');
    await tester.pump(const Duration(milliseconds: 150));
    expect(values, isEmpty);

    await tester.enterText(find.byType(TextField), 'fl');
    await tester.pump(const Duration(milliseconds: 200));
    expect(values, isEmpty);

    await tester.pump(const Duration(milliseconds: 100));
    expect(values, ['fl']);
  });

  testWidgets('huỷ widget giữa lúc debounce không để lại timer treo', (
    tester,
  ) async {
    final values = <String>[];
    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
          debounceDuration: const Duration(milliseconds: 300),
          onChanged: values.add,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump(const Duration(milliseconds: 100));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 300));
    expect(values, isEmpty);
  });

  testWidgets(
    'nút xoá ẩn khi rỗng, xoá chữ, huỷ timer và gọi onChanged("") ngay',
    (tester) async {
      final values = <String>[];
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildHarness(
          KitSearchField(
            controller: controller,
            hintText: 'Tìm kiếm',
            clearSemanticsLabel: 'Xoá nội dung',
            debounceDuration: const Duration(milliseconds: 300),
            onChanged: values.add,
          ),
        ),
      );

      expect(find.byIcon(Icons.close), findsNothing);

      await tester.enterText(find.byType(TextField), 'dart');
      await tester.pump();
      expect(find.byIcon(Icons.close), findsOneWidget);

      await tester.tap(find.byTooltip('Xoá nội dung'));
      await tester.pump();

      expect(controller.text, isEmpty);
      expect(values, ['']);
      expect(find.byIcon(Icons.close), findsNothing);

      await tester.pump(const Duration(milliseconds: 300));
      expect(values, ['']);
    },
  );

  testWidgets('gọi onSubmitted khi gửi bàn phím', (tester) async {
    String? submitted;
    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
          onSubmitted: (value) => submitted = value,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'motor');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(submitted, 'motor');
  });

  testWidgets('vô hiệu hoá không nhận focus và không hiện nút xoá', (
    tester,
  ) async {
    final focusNode = FocusNode();
    final controller = TextEditingController(text: 'sẵn có');
    addTearDown(focusNode.dispose);
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          controller: controller,
          focusNode: focusNode,
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
          enabled: false,
        ),
      ),
    );

    expect(find.byIcon(Icons.close), findsNothing);
    expect(tester.widget<SearchBar>(find.byType(SearchBar)).enabled, isFalse);
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);

    await tester.tap(find.byType(KitSearchField), warnIfMissed: false);
    await tester.pump();
    expect(focusNode.hasFocus, isFalse);
    expect(controller.text, 'sẵn có');
  });

  testWidgets('đổi controller qua didUpdateWidget hoạt động sạch', (
    tester,
  ) async {
    final controllerA = TextEditingController(text: 'A');
    final controllerB = TextEditingController(text: 'B');
    addTearDown(controllerA.dispose);
    addTearDown(controllerB.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          controller: controllerA,
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );
    expect(find.text('A'), findsOneWidget);

    await tester.pumpWidget(
      buildHarness(
        KitSearchField(
          controller: controllerB,
          hintText: 'Tìm kiếm',
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );
    expect(find.text('B'), findsOneWidget);

    await tester.pumpWidget(
      buildHarness(
        const KitSearchField(hintText: 'Tìm kiếm', clearSemanticsLabel: 'Xoá'),
      ),
    );
    expect(find.text('B'), findsNothing);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitSearchField(
            hintText: 'Tìm kiếm',
            clearSemanticsLabel: 'Xoá',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitSearchField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.byIcon(Icons.search), findsOneWidget);
      expect(find.text('Tìm kiếm'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0, bàn phím mở: không tràn', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0
      ..viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.reset);

    final controller = TextEditingController(text: 'Từ khoá dài để kiểm tra');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: KitTheme.light(),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2.0)),
            child: Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: KitSearchField(
                    controller: controller,
                    hintText: 'Tìm kiếm nội dung rất dài',
                    clearSemanticsLabel: 'Xoá nội dung tìm kiếm',
                    onChanged: (_) {},
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
