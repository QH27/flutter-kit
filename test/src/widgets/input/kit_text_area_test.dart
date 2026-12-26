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
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
    );
  }

  testWidgets('hỗ trợ nhập nhiều dòng và gọi onChanged', (tester) async {
    String? latest;
    await tester.pumpWidget(
      buildHarness(
        KitTextArea(label: 'Ghi chú', onChanged: (value) => latest = value),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'Dòng 1\nDòng 2');
    expect(latest, 'Dòng 1\nDòng 2');

    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.minLines, 3);
    expect(editable.maxLines, 6);
    expect(editable.keyboardType, TextInputType.multiline);
  });

  testWidgets('maxLength hiển thị bộ đếm và giới hạn số ký tự', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitTextArea(controller: controller, label: 'Mô tả', maxLength: 5),
      ),
    );

    expect(find.text('0/5'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '12345678');
    await tester.pump();

    expect(controller.text, '12345');
    expect(find.text('5/5'), findsOneWidget);
  });

  testWidgets('hiển thị errorText', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitTextArea(label: 'Phản hồi', errorText: 'Không được để trống'),
      ),
    );

    expect(find.text('Không được để trống'), findsOneWidget);
  });

  testWidgets('enabled: false chặn nhập dữ liệu', (tester) async {
    final controller = TextEditingController(text: 'Khoá');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitTextArea(controller: controller, label: 'Mô tả', enabled: false),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'Mới');
    expect(controller.text, 'Khoá');
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitTextArea(
            initialValue: 'Nội dung mẫu',
            label: 'Ghi chú',
            maxLength: 200,
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitTextArea));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Ghi chú'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0, bàn phím mở: không tràn', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        const KitTextArea(
          initialValue: 'Dòng một\nDòng hai\nDòng ba',
          label: 'Ghi chú chi tiết đơn hàng',
          helperText: 'Mô tả thêm để người giao hàng dễ tìm.',
          maxLength: 200,
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
