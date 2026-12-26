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

  testWidgets('mặc định ẩn mật khẩu và bấm nút để hiện rồi ẩn lại', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitPasswordField(
          initialValue: 'bi-mat',
          label: 'Mật khẩu',
          showPasswordLabel: 'Hiện mật khẩu',
          hidePasswordLabel: 'Ẩn mật khẩu',
        ),
      ),
    );

    expect(
      tester.widget<EditableText>(find.byType(EditableText)).obscureText,
      isTrue,
    );
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    expect(find.byTooltip('Hiện mật khẩu'), findsOneWidget);

    await tester.tap(find.byTooltip('Hiện mật khẩu'));
    await tester.pump();

    expect(
      tester.widget<EditableText>(find.byType(EditableText)).obscureText,
      isFalse,
    );
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    expect(find.byTooltip('Ẩn mật khẩu'), findsOneWidget);

    await tester.tap(find.byTooltip('Ẩn mật khẩu'));
    await tester.pump();

    expect(
      tester.widget<EditableText>(find.byType(EditableText)).obscureText,
      isTrue,
    );
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    expect(find.byTooltip('Hiện mật khẩu'), findsOneWidget);
  });

  testWidgets('enabled: false chặn nhập và vô hiệu nút hiện mật khẩu', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'matkhau');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitPasswordField(
          controller: controller,
          label: 'Mật khẩu',
          enabled: false,
          showPasswordLabel: 'Hiện mật khẩu',
          hidePasswordLabel: 'Ẩn mật khẩu',
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'moi');
    expect(controller.text, 'matkhau');

    await tester.tap(find.byType(IconButton), warnIfMissed: false);
    await tester.pump();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).obscureText,
      isTrue,
    );
  });

  testWidgets('hỗ trợ kiểm tra hợp lệ và hiển thị errorText', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      buildHarness(
        Form(
          key: formKey,
          child: KitPasswordField(
            label: 'Mật khẩu',
            showPasswordLabel: 'Hiện mật khẩu',
            hidePasswordLabel: 'Ẩn mật khẩu',
            validator: (value) => (value ?? '').length >= 8 ? null : 'Quá ngắn',
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), '123');
    expect(formKey.currentState?.validate(), isFalse);
    await tester.pump();
    expect(find.text('Quá ngắn'), findsOneWidget);

    await tester.pumpWidget(
      buildHarness(
        const KitPasswordField(
          label: 'Mật khẩu',
          errorText: 'Sai mật khẩu',
          showPasswordLabel: 'Hiện mật khẩu',
          hidePasswordLabel: 'Ẩn mật khẩu',
        ),
      ),
    );
    expect(find.text('Sai mật khẩu'), findsOneWidget);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitPasswordField(
            initialValue: 'matkhau123',
            label: 'Mật khẩu',
            showPasswordLabel: 'Hiện mật khẩu',
            hidePasswordLabel: 'Ẩn mật khẩu',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitPasswordField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Mật khẩu'), findsOneWidget);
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
        const KitPasswordField(
          initialValue: 'matkhau123',
          label: 'Mật khẩu đăng nhập tài khoản',
          helperText: 'Dùng ít nhất 8 ký tự gồm chữ và số.',
          showPasswordLabel: 'Hiện mật khẩu',
          hidePasswordLabel: 'Ẩn mật khẩu',
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
