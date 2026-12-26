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

  List<BoxDecoration> boxDecorations(WidgetTester tester) {
    return tester
        .widgetList<DecoratedBox>(
          find.descendant(
            of: find.byType(KitOtpField),
            matching: find.byType(DecoratedBox),
          ),
        )
        .map((box) => box.decoration)
        .whereType<BoxDecoration>()
        .toList();
  }

  Finder otpBoxText(String value) => find.descendant(
    of: find.byType(KitOtpField),
    matching: find.byWidgetPredicate(
      (widget) => widget is Text && widget.data == value,
    ),
  );

  testWidgets('nhập từng chữ số cập nhật ô hiển thị và ô đang active', (
    tester,
  ) async {
    final changes = <String>[];
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitOtpField(
          focusNode: focusNode,
          semanticsLabel: 'Mã OTP',
          onChanged: changes.add,
        ),
      ),
    );

    final context = tester.element(find.byType(KitOtpField));
    final colorScheme = context.colorScheme;

    await tester.tap(find.byType(KitOtpField));
    await tester.pump();
    expect(focusNode.hasFocus, isTrue);

    await tester.enterText(find.byType(TextField), '1');
    await tester.pump();
    expect(otpBoxText('1'), findsOneWidget);
    var boxes = boxDecorations(tester);
    expect((boxes[0].border as Border).top.color, colorScheme.outline);
    expect((boxes[1].border as Border).top.color, colorScheme.primary);
    expect((boxes[1].border as Border).top.width, 2);

    await tester.enterText(find.byType(TextField), '123');
    await tester.pump();
    expect(otpBoxText('1'), findsOneWidget);
    expect(otpBoxText('2'), findsOneWidget);
    expect(otpBoxText('3'), findsOneWidget);
    boxes = boxDecorations(tester);
    expect((boxes[3].border as Border).top.color, colorScheme.primary);
    expect(changes, ['1', '123']);
  });

  testWidgets('dán mã đầy đủ, chuỗi lẫn ký tự và cắt khi quá length', (
    tester,
  ) async {
    final completed = <String>[];
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildHarness(
        KitOtpField(
          controller: controller,
          semanticsLabel: 'Mã OTP',
          onCompleted: completed.add,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    for (final digit in ['1', '2', '3', '4', '5', '6']) {
      expect(otpBoxText(digit), findsOneWidget);
    }

    await tester.enterText(find.byType(TextField), 'Ma OTP: 65-43-21');
    await tester.pump();
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, '654321');

    // Khi ô đã đầy, LengthLimitingTextInputFormatter giữ giá trị cũ.
    await tester.enterText(find.byType(TextField), '987654321');
    await tester.pump();
    expect(editable.controller.text, '654321');

    // Khi ô trống, chuỗi dài hơn length được cắt đúng về length.
    controller.clear();
    await tester.pump();
    await tester.enterText(find.byType(TextField), '987654321');
    await tester.pump();
    expect(editable.controller.text, '987654');
    expect(completed, ['123456', '654321', '987654']);
  });

  testWidgets('onCompleted chỉ gọi 1 lần và gọi lại sau khi xoá rồi nhập đủ', (
    tester,
  ) async {
    final completed = <String>[];
    final controller = TextEditingController();
    final focusNode = FocusNode();
    addTearDown(() {
      controller.dispose();
      focusNode.dispose();
    });

    Widget buildField() => buildHarness(
      KitOtpField(
        controller: controller,
        focusNode: focusNode,
        semanticsLabel: 'Mã OTP',
        onCompleted: completed.add,
      ),
    );

    await tester.pumpWidget(buildField());
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    expect(completed, ['123456']);

    // Rebuild và đổi focus không gọi lại onCompleted.
    await tester.pumpWidget(buildField());
    focusNode.unfocus();
    await tester.pump();
    focusNode.requestFocus();
    await tester.pump();
    expect(completed, ['123456']);

    // Xoá 1 ký tự rồi nhập lại đủ 6 số -> gọi lại.
    await tester.enterText(find.byType(TextField), '12345');
    await tester.pump();
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    expect(completed, ['123456', '123456']);

    // Xoá qua controller rồi nhập lại đủ 6 số -> gọi lại.
    controller.clear();
    await tester.pump();
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    expect(completed, ['123456', '123456', '123456']);
  });

  testWidgets('obscureText: true hiện dấu chấm che thay cho chữ số', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitOtpField(obscureText: true, semanticsLabel: 'Mã PIN'),
      ),
    );

    await tester.enterText(find.byType(TextField), '1234');
    await tester.pump();

    expect(find.text('•'), findsNWidgets(4));
    expect(find.text('1'), findsNothing);
    expect(find.text('2'), findsNothing);
  });

  testWidgets(
    'có AutofillHints.oneTimeCode, semanticsLabel và length tuỳ chỉnh',
    (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitOtpField(length: 4, semanticsLabel: 'Mã PIN 4 chữ số'),
        ),
      );

      final editable = tester.widget<EditableText>(find.byType(EditableText));
      expect(editable.autofillHints, const [AutofillHints.oneTimeCode]);
      expect(boxDecorations(tester).length, 4);
      expect(find.bySemanticsLabel('Mã PIN 4 chữ số'), findsOneWidget);
    },
  );

  testWidgets('errorText dùng màu error và enabled: false chặn nhập', (
    tester,
  ) async {
    final controller = TextEditingController(text: '12');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        const KitOtpField(errorText: 'Mã OTP sai', semanticsLabel: 'Mã OTP'),
      ),
    );
    var context = tester.element(find.byType(KitOtpField));
    expect(find.text('Mã OTP sai'), findsOneWidget);
    expect(
      (boxDecorations(tester).first.border as Border).top.color,
      context.colorScheme.error,
    );

    await tester.pumpWidget(
      buildHarness(
        KitOtpField(
          controller: controller,
          enabled: false,
          semanticsLabel: 'Mã OTP',
        ),
      ),
    );
    context = tester.element(find.byType(KitOtpField));
    expect(
      boxDecorations(tester).first.color,
      context.colorScheme.surfaceContainerHighest,
    );
    await tester.enterText(find.byType(TextField), '999999');
    expect(controller.text, '12');
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      final controller = TextEditingController(text: '123');
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildHarness(
          KitOtpField(
            controller: controller,
            errorText: 'Kiểm tra theme',
            semanticsLabel: 'Mã OTP',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitOtpField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('Kiểm tra theme'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0, bàn phím mở: không tràn', (
    tester,
  ) async {
    final controller = TextEditingController(text: '123456');
    addTearDown(controller.dispose);

    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitOtpField(
          controller: controller,
          errorText: 'Mã xác thực không hợp lệ khi phóng to chữ.',
          semanticsLabel: 'Mã OTP',
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
