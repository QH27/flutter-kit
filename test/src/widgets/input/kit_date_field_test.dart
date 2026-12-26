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

  testWidgets(
    'hiển thị ngày mặc định dd/MM/yyyy và hỗ trợ formatDate tuỳ chỉnh',
    (tester) async {
      final date = DateTime(2026, 12, 25);
      await tester.pumpWidget(
        buildHarness(
          Column(
            children: [
              KitDateField(
                value: date,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030, 12, 31),
                label: 'Mặc định',
                onChanged: (_) {},
              ),
              KitDateField(
                value: date,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030, 12, 31),
                label: 'Tuỳ chỉnh',
                formatDate: (d) => '${d.year}-${d.month}-${d.day}',
                onChanged: (_) {},
              ),
              KitDateRangeField(
                value: DateTimeRange(
                  start: DateTime(2026, 12, 20),
                  end: DateTime(2026, 12, 25),
                ),
                firstDate: DateTime(2020),
                lastDate: DateTime(2030, 12, 31),
                label: 'Khoảng tuỳ chỉnh',
                formatRange: (r) => 'Từ ${r.start.day} đến ${r.end.day}',
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );

      expect(find.text('25/12/2026'), findsOneWidget);
      expect(find.text('2026-12-25'), findsOneWidget);
      expect(find.text('Từ 20 đến 25'), findsOneWidget);
    },
  );

  testWidgets(
    'mở showDatePicker, cập nhật khi xác nhận và giữ nguyên giá trị cũ khi huỷ',
    (tester) async {
      DateTime? selected = DateTime(2026, 6, 15);

      await tester.pumpWidget(
        buildHarness(
          StatefulBuilder(
            builder: (context, setState) => KitDateField(
              value: selected,
              firstDate: DateTime(2026, 6, 1),
              lastDate: DateTime(2026, 6, 30),
              label: 'Ngày hẹn',
              cancelText: 'Huỷ',
              confirmText: 'Chọn',
              onChanged: (value) => setState(() => selected = value),
            ),
          ),
        ),
      );

      // Mở picker và xác nhận ngày mới
      await tester.tap(find.text('15/06/2026'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('20'));
      await tester.tap(find.text('Chọn'));
      await tester.pumpAndSettle();

      expect(selected, DateTime(2026, 6, 20));
      expect(find.text('20/06/2026'), findsOneWidget);

      // Mở lại, chọn ngày khác nhưng bấm Huỷ -> vẫn giữ 20/06/2026
      await tester.tap(find.text('20/06/2026'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('10'));
      await tester.tap(find.text('Huỷ'));
      await tester.pumpAndSettle();

      expect(selected, DateTime(2026, 6, 20));
      expect(find.text('20/06/2026'), findsOneWidget);
    },
  );

  testWidgets(
    'kẹp initialDate an toàn khi khoảng firstDate..lastDate nằm trong quá khứ hoặc tương lai',
    (tester) async {
      await tester.pumpWidget(
        buildHarness(
          Column(
            children: [
              KitDateField(
                firstDate: DateTime(2000, 1, 1),
                lastDate: DateTime(2010, 12, 31),
                label: 'Quá khứ',
                hint: 'Chọn quá khứ',
                cancelText: 'Huỷ',
                onChanged: (_) {},
              ),
              KitDateField(
                firstDate: DateTime(2035, 1, 1),
                lastDate: DateTime(2040, 12, 31),
                label: 'Tương lai',
                hint: 'Chọn tương lai',
                cancelText: 'Huỷ',
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Chọn quá khứ'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Huỷ'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Chọn tương lai'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Huỷ'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'nút xoá đặt lại null và ẩn khi value là null hoặc enabled: false',
    (tester) async {
      DateTime? selected = DateTime(2026, 12, 25);

      await tester.pumpWidget(
        buildHarness(
          StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                KitDateField(
                  value: selected,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030, 12, 31),
                  label: 'Ngày giao',
                  hint: 'Chưa chọn',
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá ngày',
                  onChanged: (value) => setState(() => selected = value),
                ),
                KitDateField(
                  value: DateTime(2026, 1, 1),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030, 12, 31),
                  label: 'Bị khoá',
                  enabled: false,
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá ngày khoá',
                  onChanged: (_) {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byTooltip('Xoá ngày'), findsOneWidget);
      expect(find.byTooltip('Xoá ngày khoá'), findsNothing);

      await tester.tap(find.byTooltip('Xoá ngày'));
      await tester.pump();

      expect(selected, isNull);
      expect(find.text('Chưa chọn'), findsOneWidget);
      expect(find.byTooltip('Xoá ngày'), findsNothing);

      // Chạm trường bị khoá không mở DatePicker
      await tester.tap(find.text('01/01/2026'));
      await tester.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsNothing);
    },
  );

  testWidgets(
    'KitDateRangeField hiển thị khoảng ngày, mở showDateRangePicker, giữ giá trị khi huỷ và xoá về null',
    (tester) async {
      DateTimeRange? range = DateTimeRange(
        start: DateTime(2026, 6, 5),
        end: DateTime(2026, 6, 8),
      );

      await tester.pumpWidget(
        buildHarness(
          StatefulBuilder(
            builder: (context, setState) => KitDateRangeField(
              value: range,
              firstDate: DateTime(2026, 6, 1),
              lastDate: DateTime(2026, 6, 30),
              label: 'Khoảng ngày',
              hint: 'Chọn khoảng',
              saveText: 'Lưu',
              showClearButton: true,
              clearSemanticsLabel: 'Xoá khoảng',
              onChanged: (value) => setState(() => range = value),
            ),
          ),
        ),
      );

      expect(find.text('05/06/2026 - 08/06/2026'), findsOneWidget);

      // Mở range picker và huỷ bằng nút đóng trên dialog
      await tester.tap(find.text('05/06/2026 - 08/06/2026'));
      await tester.pumpAndSettle();
      expect(find.byType(DateRangePickerDialog), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(DateRangePickerDialog),
          matching: find.byIcon(Icons.close),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        range,
        DateTimeRange(start: DateTime(2026, 6, 5), end: DateTime(2026, 6, 8)),
      );

      // Mở lại và chọn khoảng mới 10..15 rồi bấm Lưu
      await tester.tap(find.text('05/06/2026 - 08/06/2026'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('10'));
      await tester.tap(find.text('15'));
      await tester.tap(find.text('Lưu'));
      await tester.pumpAndSettle();

      expect(
        range,
        DateTimeRange(start: DateTime(2026, 6, 10), end: DateTime(2026, 6, 15)),
      );
      expect(find.text('10/06/2026 - 15/06/2026'), findsOneWidget);

      // Xoá khoảng ngày về null
      await tester.tap(find.byTooltip('Xoá khoảng'));
      await tester.pump();
      expect(range, isNull);
      expect(find.text('Chọn khoảng'), findsOneWidget);
    },
  );

  testWidgets(
    'Form validation hoạt động cho KitDateField và KitDateRangeField',
    (tester) async {
      final formKey = GlobalKey<FormState>();

      await tester.pumpWidget(
        buildHarness(
          Form(
            key: formKey,
            child: Column(
              children: [
                KitDateField(
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  label: 'Ngày',
                  validator: (v) => v == null ? 'Thiếu ngày' : null,
                  onChanged: (_) {},
                ),
                KitDateRangeField(
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  label: 'Khoảng',
                  validator: (v) => v == null ? 'Thiếu khoảng' : null,
                  onChanged: (_) {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(formKey.currentState?.validate(), isFalse);
      await tester.pump();

      expect(find.text('Thiếu ngày'), findsOneWidget);
      expect(find.text('Thiếu khoảng'), findsOneWidget);
    },
  );

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitDateField(
            value: DateTime(2026, 12, 25),
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            label: 'Ngày chọn',
            onChanged: (_) {},
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitDateField));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('25/12/2026'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        Column(
          children: [
            KitDateField(
              value: DateTime(2026, 12, 25),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
              label: 'Ngày nhận hàng dự kiến',
              helperText: 'Kiểm tra hiển thị khi phóng to chữ gấp đôi.',
              showClearButton: true,
              clearSemanticsLabel: 'Xoá ngày',
              onChanged: (_) {},
            ),
            const SizedBox(height: 16),
            KitDateRangeField(
              value: DateTimeRange(
                start: DateTime(2026, 12, 20),
                end: DateTime(2026, 12, 26),
              ),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
              label: 'Khoảng thời gian áp dụng',
              showClearButton: true,
              clearSemanticsLabel: 'Xoá khoảng',
              onChanged: (_) {},
            ),
          ],
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
