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

  testWidgets('nhập chữ gọi onChanged với giá trị mới', (tester) async {
    final changes = <String>[];
    await tester.pumpWidget(
      buildHarness(KitTextField(label: 'Họ tên', onChanged: changes.add)),
    );

    await tester.enterText(find.byType(TextFormField), 'An');
    expect(changes, ['An']);
  });

  testWidgets('nút xoá chỉ hiện khi có chữ và xoá sạch kèm onChanged("")', (
    tester,
  ) async {
    final changes = <String>[];
    await tester.pumpWidget(
      buildHarness(
        KitTextField(
          label: 'Tìm kiếm',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá nội dung',
          onChanged: changes.add,
        ),
      ),
    );

    expect(find.byIcon(Icons.close), findsNothing);

    await tester.enterText(find.byType(TextFormField), 'flutter');
    await tester.pump();

    expect(find.byIcon(Icons.close), findsOneWidget);
    expect(find.byTooltip('Xoá nội dung'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(find.byIcon(Icons.close), findsNothing);
    expect(changes.last, '');
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, '');
  });

  testWidgets('Form validation hiện lỗi nhưng vẫn giữ nguyên chữ đã nhập', (
    tester,
  ) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      buildHarness(
        Form(
          key: formKey,
          child: KitTextField(
            label: 'Email',
            validator: (value) =>
                (value != null && value.contains('@')) ? null : 'Email sai',
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'khong-hop-le');
    expect(formKey.currentState?.validate(), isFalse);
    await tester.pump();

    expect(find.text('Email sai'), findsOneWidget);
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, 'khong-hop-le');
  });

  testWidgets('hiển thị errorText truyền trực tiếp', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitTextField(label: 'Tên đăng nhập', errorText: 'Tên đã tồn tại'),
      ),
    );

    expect(find.text('Tên đã tồn tại'), findsOneWidget);
  });

  testWidgets('enabled: false chặn nhập và ẩn nút xoá', (tester) async {
    final controller = TextEditingController(text: 'Cố định');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitTextField(
          controller: controller,
          label: 'Mã',
          enabled: false,
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );

    expect(find.byIcon(Icons.close), findsNothing);
    await tester.enterText(find.byType(TextFormField), 'Mới');
    expect(controller.text, 'Cố định');
  });

  testWidgets('readOnly: true chặn sửa nội dung và ẩn nút xoá', (tester) async {
    final controller = TextEditingController(text: 'Chỉ đọc');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitTextField(
          controller: controller,
          label: 'Ghi chú',
          readOnly: true,
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );

    expect(find.byIcon(Icons.close), findsNothing);
    await tester.enterText(find.byType(TextFormField), 'Thay đổi');
    expect(controller.text, 'Chỉ đọc');
  });

  testWidgets('controller ngoài không bị dispose khi widget unmount', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'Giữ lại');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitTextField(
          controller: controller,
          label: 'Trường',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );

    await tester.pumpWidget(buildHarness(const SizedBox()));

    expect(() => controller.text = 'Vẫn dùng được', returnsNormally);
    expect(controller.text, 'Vẫn dùng được');
  });

  testWidgets('đổi controller hoặc huỷ widget không lỗi dispose', (
    tester,
  ) async {
    final first = TextEditingController(text: 'Một');
    final second = TextEditingController(text: 'Hai');
    addTearDown(() {
      first.dispose();
      second.dispose();
    });

    await tester.pumpWidget(
      buildHarness(
        const KitTextField(
          initialValue: 'Nội bộ',
          label: 'Trường',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );

    await tester.pumpWidget(
      buildHarness(
        KitTextField(
          controller: first,
          label: 'Trường',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );
    expect(find.text('Một'), findsOneWidget);

    await tester.pumpWidget(
      buildHarness(
        KitTextField(
          controller: second,
          label: 'Trường',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );
    expect(find.text('Hai'), findsOneWidget);

    await tester.pumpWidget(buildHarness(const SizedBox()));
    expect(tester.takeException(), isNull);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitTextField(
            initialValue: 'Dữ liệu',
            label: 'Tiêu đề',
            helperText: 'Gợi ý',
            prefixIcon: Icon(Icons.edit),
            showClearButton: true,
            clearSemanticsLabel: 'Xoá',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitTextField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Tiêu đề'), findsOneWidget);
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
        const KitTextField(
          initialValue: 'Nội dung dài để kiểm tra không bị tràn bố cục',
          label: 'Địa chỉ email công việc',
          helperText: 'Hướng dẫn ngắn khi chữ phóng to gấp đôi.',
          prefixIcon: Icon(Icons.email_outlined),
          suffixIcon: Icon(Icons.check_circle_outline),
          showClearButton: true,
          clearSemanticsLabel: 'Xoá nội dung',
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
