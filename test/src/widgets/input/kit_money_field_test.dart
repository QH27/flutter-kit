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

  group('KitVndInputFormatter', () {
    const formatter = KitVndInputFormatter();

    test('parse tách chữ số và trả null khi rỗng hoặc tràn số nguyên', () {
      expect(KitVndInputFormatter.parse('150.000'), 150000);
      expect(KitVndInputFormatter.parse('1,250,000 đ'), 1250000);
      expect(KitVndInputFormatter.parse('1.250.000 VND'), 1250000);
      expect(KitVndInputFormatter.parse('000'), 0);
      expect(KitVndInputFormatter.parse(''), isNull);
      expect(KitVndInputFormatter.parse('abc'), isNull);
      expect(KitVndInputFormatter.parse('99999999999999999999999'), isNull);
    });

    test('xoá lùi ngay sau dấu phân cách sẽ xoá luôn chữ số đứng trước', () {
      final result1 = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '1.234',
          selection: TextSelection.collapsed(offset: 2),
        ),
        const TextEditingValue(
          text: '1234',
          selection: TextSelection.collapsed(offset: 1),
        ),
      );
      expect(result1.text, '234');
      expect(result1.selection.baseOffset, 0);

      final result2 = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '12.345',
          selection: TextSelection.collapsed(offset: 3),
        ),
        const TextEditingValue(
          text: '12345',
          selection: TextSelection.collapsed(offset: 2),
        ),
      );
      expect(result2.text, '1.345');
      expect(result2.selection.baseOffset, 1);

      final result3 = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '1.234.567',
          selection: TextSelection.collapsed(offset: 6),
        ),
        const TextEditingValue(
          text: '1.234567',
          selection: TextSelection.collapsed(offset: 5),
        ),
      );
      expect(result3.text, '123.567');
      expect(result3.selection.baseOffset, 3);

      final result4 = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '1.000',
          selection: TextSelection.collapsed(offset: 2),
        ),
        const TextEditingValue(
          text: '1000',
          selection: TextSelection.collapsed(offset: 1),
        ),
      );
      expect(result4.text, '0');
      expect(result4.selection.baseOffset, 0);
    });

    test('loại bỏ số 0 đứng đầu và giữ đúng vị trí con trỏ', () {
      final zeros = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
          text: '000',
          selection: TextSelection.collapsed(offset: 3),
        ),
      );
      expect(zeros.text, '0');
      expect(zeros.selection.baseOffset, 1);

      final leading = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
          text: '050',
          selection: TextSelection.collapsed(offset: 3),
        ),
      );
      expect(leading.text, '50');
      expect(leading.selection.baseOffset, 2);

      final midLeading = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '150',
          selection: TextSelection.collapsed(offset: 0),
        ),
        const TextEditingValue(
          text: '0150',
          selection: TextSelection.collapsed(offset: 1),
        ),
      );
      expect(midLeading.text, '150');
      expect(midLeading.selection.baseOffset, 0);
    });

    test('xoá chữ số ở giữa chuỗi giữ đúng vị trí con trỏ', () {
      final deleted = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '1.234.567',
          selection: TextSelection.collapsed(offset: 5),
        ),
        const TextEditingValue(
          text: '1.23.567',
          selection: TextSelection.collapsed(offset: 4),
        ),
      );
      expect(deleted.text, '123.567');
      expect(deleted.selection.baseOffset, 3);
    });

    test('chặn vượt maxAmount và tràn int64', () {
      const capped = KitVndInputFormatter(maxAmount: 50000);
      const old = TextEditingValue(
        text: '50.000',
        selection: TextSelection.collapsed(offset: 6),
      );
      final over = capped.formatEditUpdate(
        old,
        const TextEditingValue(
          text: '50.0001',
          selection: TextSelection.collapsed(offset: 7),
        ),
      );
      expect(over, old);

      final overflow = capped.formatEditUpdate(
        old,
        const TextEditingValue(
          text: '99999999999999999999999',
          selection: TextSelection.collapsed(offset: 23),
        ),
      );
      expect(overflow, old);
    });

    test('dán chuỗi đã định dạng và xử lý selection không hợp lệ', () {
      final pasted = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: '1,250,000 đ'),
      );
      expect(pasted.text, '1.250.000');
      expect(pasted.selection.baseOffset, 9);
    });
  });

  testWidgets('gõ 150000 định dạng thành 150.000 và gọi onChanged(150000)', (
    tester,
  ) async {
    final changes = <int?>[];
    await tester.pumpWidget(
      buildHarness(KitMoneyField(label: 'Số tiền', onChanged: changes.add)),
    );

    await tester.enterText(find.byType(TextFormField), '150000');
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, '150.000');
    expect(changes, [150000]);
  });

  testWidgets('dán "1,250,000 đ" tách đúng số tiền 1250000', (tester) async {
    final changes = <int?>[];
    await tester.pumpWidget(
      buildHarness(KitMoneyField(label: 'Số tiền', onChanged: changes.add)),
    );

    await tester.enterText(find.byType(TextFormField), '1,250,000 đ');
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, '1.250.000');
    expect(changes, [1250000]);
  });

  testWidgets('nút xoá đưa nội dung về rỗng và gọi onChanged(null)', (
    tester,
  ) async {
    final changes = <int?>[];
    await tester.pumpWidget(
      buildHarness(
        KitMoneyField(
          initialAmount: 50000,
          label: 'Số tiền',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá số tiền',
          onChanged: changes.add,
        ),
      ),
    );

    expect(find.text('50.000'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(changes, [null]);
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, '');
  });

  testWidgets('Form validator nhận đúng int? đã parse', (tester) async {
    final formKey = GlobalKey<FormState>();
    final received = <int?>[];
    await tester.pumpWidget(
      buildHarness(
        Form(
          key: formKey,
          child: KitMoneyField(
            label: 'Số tiền',
            validator: (amount) {
              received.add(amount);
              if (amount == null || amount < 10000) {
                return 'Tối thiểu 10.000 ₫';
              }
              return null;
            },
          ),
        ),
      ),
    );

    expect(formKey.currentState?.validate(), isFalse);
    await tester.pump();
    expect(find.text('Tối thiểu 10.000 ₫'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '5000');
    expect(formKey.currentState?.validate(), isFalse);

    await tester.enterText(find.byType(TextFormField), '15000');
    expect(formKey.currentState?.validate(), isTrue);
    expect(received, [null, 5000, 15000]);
  });

  testWidgets('enabled: false chặn nhập và hiển thị errorText', (tester) async {
    final controller = TextEditingController(text: '25.000');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitMoneyField(
          controller: controller,
          label: 'Số tiền',
          errorText: 'Số tiền lỗi',
          enabled: false,
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );

    expect(find.text('Số tiền lỗi'), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);
    await tester.enterText(find.byType(TextFormField), '99999');
    expect(controller.text, '25.000');
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitMoneyField(
            initialAmount: 150000,
            label: 'Tổng tiền',
            helperText: 'Đơn vị đồng',
            showClearButton: true,
            clearSemanticsLabel: 'Xoá',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitMoneyField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('₫'), findsOneWidget);
      expect(find.text('150.000'), findsOneWidget);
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
        const KitMoneyField(
          initialAmount: 999999999999,
          label: 'Số tiền thanh toán đơn hàng',
          helperText: 'Kiểm tra bố cục khi phóng to chữ gấp đôi.',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá số tiền',
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
