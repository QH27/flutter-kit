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

  group('KitVnPhone', () {
    test('chấp nhận đầy đủ đầu số di động Việt Nam hợp lệ 03/05/07/08/09', () {
      for (final prefix in ['03', '05', '07', '08', '09']) {
        expect(KitVnPhone.isValid('${prefix}12345678'), isTrue);
      }
      expect(KitVnPhone.isValid('+84 912 345 678'), isTrue);
      expect(KitVnPhone.isValid('+84 0912 345 678'), isTrue);
      expect(KitVnPhone.isValid('0084 912 345 678'), isTrue);
      expect(KitVnPhone.isValid('84912345678'), isTrue);
      expect(KitVnPhone.isValid('0912-345-678'), isTrue);
    });

    test('từ chối đầu số sai và độ dài không hợp lệ', () {
      for (final prefix in ['01', '02', '04', '06', '12']) {
        expect(KitVnPhone.isValid('${prefix}12345678'), isFalse);
      }
      expect(KitVnPhone.isValid('091234567'), isFalse);
      expect(KitVnPhone.isValid('09123456789'), isFalse);
      expect(KitVnPhone.isValid('+84 912 345 6789'), isFalse);
      expect(KitVnPhone.isValid('0084 912 345 67'), isFalse);
      expect(KitVnPhone.isValid(''), isFalse);
      expect(KitVnPhone.isValid('khong-hop-le'), isFalse);
    });

    test('normalize và format xử lý đúng tiền tố và định dạng từng phần', () {
      expect(KitVnPhone.normalize('+84 912 345 678'), '0912345678');
      expect(KitVnPhone.normalize('+84 0912 345 678'), '0912345678');
      expect(KitVnPhone.normalize('0084 912 345 678'), '0912345678');
      expect(KitVnPhone.normalize('0084 0912 345 678'), '0912345678');
      expect(KitVnPhone.normalize('84912345678'), '0912345678');
      expect(KitVnPhone.normalize('0912-345-678'), '0912345678');
      expect(KitVnPhone.normalize('091234567899'), '0912345678');

      expect(KitVnPhone.format('0912'), '0912');
      expect(KitVnPhone.format('09123'), '0912 3');
      expect(KitVnPhone.format('09123456'), '0912 345 6');
      expect(KitVnPhone.format('0912345678'), '0912 345 678');
    });
  });

  group('KitVnPhoneInputFormatter', () {
    const formatter = KitVnPhoneInputFormatter();

    test('xoá lùi ngay sau dấu cách sẽ xoá chữ số trước dấu cách', () {
      final result1 = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '0912 345',
          selection: TextSelection.collapsed(offset: 5),
        ),
        const TextEditingValue(
          text: '0912345',
          selection: TextSelection.collapsed(offset: 4),
        ),
      );
      expect(result1.text, '0913 45');
      expect(result1.selection.baseOffset, 3);

      final result2 = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '0912 345 6',
          selection: TextSelection.collapsed(offset: 9),
        ),
        const TextEditingValue(
          text: '0912 3456',
          selection: TextSelection.collapsed(offset: 8),
        ),
      );
      expect(result2.text, '0912 346');
      expect(result2.selection.baseOffset, 7);
    });

    test(
      'xoá và chèn giữa chuỗi giữ đúng vị trí con trỏ và giới hạn 10 số',
      () {
        final deleted = formatter.formatEditUpdate(
          const TextEditingValue(
            text: '0912 345 678',
            selection: TextSelection.collapsed(offset: 6),
          ),
          const TextEditingValue(
            text: '0912 45 678',
            selection: TextSelection.collapsed(offset: 5),
          ),
        );
        expect(deleted.text, '0912 456 78');
        expect(deleted.selection.baseOffset, 4);

        final capped = formatter.formatEditUpdate(
          const TextEditingValue(
            text: '0912 345 678',
            selection: TextSelection.collapsed(offset: 12),
          ),
          const TextEditingValue(
            text: '0912 345 6789',
            selection: TextSelection.collapsed(offset: 13),
          ),
        );
        expect(capped.text, '0912 345 678');
        expect(capped.selection.baseOffset, 12);
      },
    );
  });

  testWidgets('dán nhiều định dạng chuẩn hoá về 0912 345 678', (tester) async {
    final changes = <String>[];
    await tester.pumpWidget(
      buildHarness(KitPhoneField(label: 'SĐT', onChanged: changes.add)),
    );

    for (final raw in [
      '+84 912 345 678',
      '+84 0912 345 678',
      '84912345678',
      '0912-345-678',
    ]) {
      await tester.enterText(find.byType(TextFormField), raw);
      final editable = tester.widget<EditableText>(find.byType(EditableText));
      expect(editable.controller.text, '0912 345 678');
      expect(changes.last, '0912345678');
    }
  });

  testWidgets(
    'Form validation ưu tiên validator tuỳ chỉnh rồi kiểm tra số VN',
    (tester) async {
      final formKey = GlobalKey<FormState>();
      final received = <String?>[];
      await tester.pumpWidget(
        buildHarness(
          Form(
            key: formKey,
            child: KitPhoneField(
              label: 'SĐT',
              invalidPhoneMessage: 'Số điện thoại không hợp lệ',
              validator: (value) {
                received.add(value);
                if (value == null || value.isEmpty) {
                  return 'Bắt buộc nhập';
                }
                return null;
              },
            ),
          ),
        ),
      );

      expect(formKey.currentState?.validate(), isFalse);
      await tester.pump();
      expect(find.text('Bắt buộc nhập'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), '0112345678');
      expect(formKey.currentState?.validate(), isFalse);
      await tester.pump();
      expect(find.text('Số điện thoại không hợp lệ'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), '+84 912 345 678');
      expect(formKey.currentState?.validate(), isTrue);
      expect(received, ['', '0112345678', '0912345678']);
    },
  );

  testWidgets('cấu hình bàn phím phone và autofill telephoneNumber', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(const KitPhoneField(label: 'Số điện thoại')),
    );

    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.keyboardType, TextInputType.phone);
    expect(editable.autofillHints, const [AutofillHints.telephoneNumber]);
  });

  testWidgets('enabled: false chặn nhập và hiển thị errorText', (tester) async {
    final controller = TextEditingController(text: '0912 345 678');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitPhoneField(
          controller: controller,
          label: 'SĐT',
          errorText: 'Lỗi số điện thoại',
          enabled: false,
          showClearButton: true,
          clearSemanticsLabel: 'Xoá',
        ),
      ),
    );

    expect(find.text('Lỗi số điện thoại'), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);
    await tester.enterText(find.byType(TextFormField), '0987654321');
    expect(controller.text, '0912 345 678');
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitPhoneField(
            initialValue: '+84 912 345 678',
            label: 'Số điện thoại',
            helperText: 'Hỗ trợ dán +84',
            showClearButton: true,
            clearSemanticsLabel: 'Xoá',
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitPhoneField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('0912 345 678'), findsOneWidget);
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
        const KitPhoneField(
          initialValue: '0912345678',
          label: 'Số điện thoại người nhận hàng',
          helperText: 'Kiểm tra hiển thị khi phóng to chữ gấp đôi.',
          showClearButton: true,
          clearSemanticsLabel: 'Xoá số điện thoại',
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
