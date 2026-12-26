import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const sampleOptions = [
    KitSelectOption(value: 'hn', label: 'Hà Nội', subtitle: 'Thủ đô miền Bắc'),
    KitSelectOption(
      value: 'hcm',
      label: 'TP. Hồ Chí Minh',
      subtitle: 'Trung tâm miền Nam',
    ),
    KitSelectOption(value: 'dn', label: 'Đà Nẵng', subtitle: 'Thành phố biển'),
    KitSelectOption(
      value: 'pq',
      label: 'Phú Quốc',
      subtitle: 'Tạm ngưng phục vụ',
      enabled: false,
    ),
  ];

  Widget buildHarness({
    ThemeData? theme,
    double textScale = 1.0,
    required Widget Function(BuildContext context) builder,
  }) {
    return MaterialApp(
      theme: theme ?? KitTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(
          body: Builder(
            builder: (context) => Padding(
              padding: const EdgeInsets.all(16),
              child: builder(context),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets(
    'chọn một mục: đánh dấu mục đang chọn và trả về giá trị khi chạm',
    (tester) async {
      String? result;
      late BuildContext hostContext;

      await tester.pumpWidget(
        buildHarness(
          builder: (context) {
            hostContext = context;
            return const SizedBox();
          },
        ),
      );

      showKitSelectSheet<String>(
        context: hostContext,
        title: 'Chọn thành phố',
        options: sampleOptions,
        selectedValue: 'hn',
      ).then((value) => result = value);

      await tester.pumpAndSettle();

      expect(find.text('Chọn thành phố'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);

      await tester.tap(find.text('Đà Nẵng'));
      await tester.pumpAndSettle();

      expect(result, 'dn');
    },
  );

  testWidgets('mục enabled: false không thể chọn và không đóng sheet', (
    tester,
  ) async {
    String? result;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildHarness(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitSelectSheet<String>(
      context: hostContext,
      title: 'Chọn thành phố',
      options: sampleOptions,
    ).then((value) => result = value);

    await tester.pumpAndSettle();

    await tester.tap(find.text('Phú Quốc'));
    await tester.pumpAndSettle();

    expect(result, isNull);
    expect(find.text('Chọn thành phố'), findsOneWidget);
  });

  testWidgets(
    'tìm kiếm tiếng Việt không dấu ("ha noi" khớp "Hà Nội") và hiện empty state khi không khớp',
    (tester) async {
      late BuildContext hostContext;

      await tester.pumpWidget(
        buildHarness(
          builder: (context) {
            hostContext = context;
            return const SizedBox();
          },
        ),
      );

      showKitSelectSheet<String>(
        context: hostContext,
        title: 'Chọn thành phố',
        options: sampleOptions,
        searchable: true,
        searchHintText: 'Tìm thành phố...',
        clearSemanticsLabel: 'Xoá từ khoá',
        emptyTitle: 'Không có kết quả',
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'ha noi');
      await tester.pumpAndSettle();

      expect(find.text('Hà Nội'), findsOneWidget);
      expect(find.text('Đà Nẵng'), findsNothing);

      await tester.enterText(find.byType(TextField), 'khong ton tai');
      await tester.pumpAndSettle();

      expect(find.byType(KitEmptyState), findsOneWidget);
      expect(find.byIcon(Icons.search_off), findsOneWidget);
      expect(find.text('Không có kết quả'), findsOneWidget);
    },
  );

  testWidgets(
    'chọn nhiều mục: giữ lựa chọn qua tìm kiếm, xác nhận trả về danh sách, huỷ trả về null',
    (tester) async {
      List<String>? result;
      late BuildContext hostContext;

      await tester.pumpWidget(
        buildHarness(
          builder: (context) {
            hostContext = context;
            return const SizedBox();
          },
        ),
      );

      showKitMultiSelectSheet<String>(
        context: hostContext,
        title: 'Chọn nhiều thành phố',
        options: sampleOptions,
        selectedValues: const ['hn'],
        confirmLabel: 'Xác nhận',
        searchable: true,
        searchHintText: 'Tìm...',
        clearSemanticsLabel: 'Xoá',
        emptyTitle: 'Trống',
      ).then((value) => result = value);

      await tester.pumpAndSettle();

      // Mục disabled không thay đổi khi chạm
      await tester.tap(find.text('Phú Quốc'));
      await tester.pump();

      // Lọc để chọn thêm Đà Nẵng
      await tester.enterText(find.byType(TextField), 'da nang');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Đà Nẵng'));
      await tester.pump();

      // Xoá lọc: Hà Nội vẫn giữ trạng thái đã chọn
      await tester.tap(find.byTooltip('Xoá'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Xác nhận'));
      await tester.pumpAndSettle();

      expect(result, unorderedEquals(['hn', 'dn']));

      // Mở lại và đóng bằng chạm nền ngoài -> trả về null
      List<String>? dismissedResult = ['placeholder'];
      showKitMultiSelectSheet<String>(
        context: hostContext,
        title: 'Chọn nhiều thành phố',
        options: sampleOptions,
        confirmLabel: 'Xác nhận',
      ).then((value) => dismissedResult = value);

      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      expect(dismissedResult, isNull);
    },
  );

  testWidgets(
    'KitSelectField hiển thị nhãn, kiểm tra Form và tôn trọng enabled: false',
    (tester) async {
      final formKey = GlobalKey<FormState>();
      String? selectedValue;

      await tester.pumpWidget(
        buildHarness(
          builder: (context) => StatefulBuilder(
            builder: (context, setState) => Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  KitSelectField<String>(
                    value: selectedValue,
                    label: 'Thành phố',
                    hint: 'Chạm để chọn',
                    options: sampleOptions,
                    validator: (value) =>
                        value == null ? 'Cần chọn thành phố' : null,
                    onChanged: (value) => setState(() => selectedValue = value),
                  ),
                  KitSelectField<String>(
                    value: 'dn',
                    label: 'Trường khoá',
                    enabled: false,
                    options: sampleOptions,
                    onChanged: (_) {},
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Thành phố'), findsOneWidget);
      expect(find.text('Chạm để chọn'), findsOneWidget);
      expect(find.byIcon(Icons.keyboard_arrow_down), findsNWidgets(2));

      expect(formKey.currentState?.validate(), isFalse);
      await tester.pump();
      expect(find.text('Cần chọn thành phố'), findsOneWidget);

      // Chạm trường khoá không mở sheet
      await tester.tap(find.text('Trường khoá'));
      await tester.pumpAndSettle();
      expect(find.text('Hà Nội'), findsNothing);

      // Chạm trường mở được và chọn mục
      await tester.tap(find.text('Chạm để chọn'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hà Nội'));
      await tester.pumpAndSettle();

      expect(selectedValue, 'hn');
      expect(find.text('Hà Nội'), findsOneWidget);
      expect(formKey.currentState?.validate(), isTrue);
    },
  );

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          theme: theme,
          builder: (_) => KitSelectField<String>(
            value: 'hn',
            label: 'Thành phố',
            options: sampleOptions,
            onChanged: (_) {},
          ),
        ),
      );

      final context = tester.element(find.byType(KitSelectField<String>));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Hà Nội'), findsOneWidget);
    });
  }

  testWidgets(
    'màn hình 320 × 568, chữ 2.0, bàn phím mở (viewInsets = 300): không tràn',
    (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1.0
        ..viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.reset);

      late BuildContext hostContext;

      await tester.pumpWidget(
        buildHarness(
          textScale: 2.0,
          builder: (context) {
            hostContext = context;
            return KitSelectField<String>(
              value: 'hcm',
              label: 'Tỉnh / thành phố nhận hàng',
              options: sampleOptions,
              onChanged: (_) {},
            );
          },
        ),
      );

      expect(tester.takeException(), isNull);

      showKitMultiSelectSheet<String>(
        context: hostContext,
        title: 'Chọn nhiều mục',
        options: List.generate(
          20,
          (i) => KitSelectOption(value: '$i', label: 'Mục lựa chọn số $i'),
        ),
        confirmLabel: 'Xác nhận',
        searchable: true,
        searchHintText: 'Tìm mục...',
        clearSemanticsLabel: 'Xoá',
        emptyTitle: 'Không có mục nào',
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    },
  );
}
