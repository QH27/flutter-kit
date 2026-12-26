import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildApp({
    ThemeData? theme,
    TextScaler textScaler = TextScaler.noScaling,
    required Widget Function(BuildContext context) builder,
  }) {
    return Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: textScaler),
        child: MaterialApp(
          theme: theme ?? KitTheme.light(),
          home: Scaffold(body: Builder(builder: builder)),
        ),
      ),
    );
  }

  testWidgets(
    'mở sheet, hiện tiêu đề, drag handle và trả về giá trị qua Navigator.pop',
    (tester) async {
      String? returnedValue;
      late BuildContext hostContext;

      await tester.pumpWidget(
        buildApp(
          builder: (context) {
            hostContext = context;
            return const SizedBox();
          },
        ),
      );

      showKitBottomSheet<String>(
        context: hostContext,
        title: 'Chọn phương thức',
        builder: (sheetContext) => FilledButton(
          onPressed: () => Navigator.of(sheetContext).pop('da_chon'),
          child: const Text('Chọn'),
        ),
      ).then((value) => returnedValue = value);

      await tester.pumpAndSettle();

      expect(find.text('Chọn phương thức'), findsOneWidget);
      expect(find.text('Chọn'), findsOneWidget);
      expect(
        tester.widget<BottomSheet>(find.byType(BottomSheet)).showDragHandle,
        isTrue,
      );

      await tester.tap(find.text('Chọn'));
      await tester.pumpAndSettle();

      expect(returnedValue, 'da_chon');
      expect(find.byType(KitBottomSheet), findsNothing);
    },
  );

  testWidgets('sheet không truyền title thì không dựng Text tiêu đề', (
    tester,
  ) async {
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitBottomSheet<void>(
      context: hostContext,
      builder: (_) => const Text('Nội dung'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Nội dung'), findsOneWidget);
    final column = tester.widget<Column>(
      find.descendant(
        of: find.byType(KitBottomSheet),
        matching: find.byType(Column),
      ),
    );
    expect(column.children, hasLength(1));
  });

  testWidgets('isDismissible false chặn chạm nền ngoài để đóng', (
    tester,
  ) async {
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitBottomSheet<void>(
      context: hostContext,
      title: 'Bắt buộc',
      isDismissible: false,
      enableDrag: false,
      showDragHandle: false,
      builder: (sheetContext) => FilledButton(
        onPressed: () => Navigator.of(sheetContext).pop(),
        child: const Text('Đóng'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.byType(KitBottomSheet), findsOneWidget);

    await tester.tap(find.text('Đóng'));
    await tester.pumpAndSettle();
    expect(find.byType(KitBottomSheet), findsNothing);
  });

  testWidgets(
    'khi bàn phím mở (viewInsets.bottom = 300), sheet đệm đáy 300 và không tràn',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.reset);

      late BuildContext hostContext;

      await tester.pumpWidget(
        buildApp(
          builder: (context) {
            hostContext = context;
            return const SizedBox();
          },
        ),
      );

      showKitBottomSheet<void>(
        context: hostContext,
        title: 'Ghi chú',
        builder: (_) => const TextField(
          decoration: InputDecoration(labelText: 'Nhập nội dung'),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final paddings = tester.widgetList<Padding>(
        find.ancestor(
          of: find.byType(KitBottomSheet),
          matching: find.byType(Padding),
        ),
      );
      expect(
        paddings.map((padding) => padding.padding),
        contains(const EdgeInsets.only(bottom: 300)),
      );
      expect(
        tester.getBottomRight(find.byType(TextField)).dy,
        lessThanOrEqualTo(268),
      );
    },
  );

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('không tràn trên 320x568 với textScale 2.0 ở theme $name', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      late BuildContext hostContext;

      await tester.pumpWidget(
        buildApp(
          theme: theme,
          textScaler: const TextScaler.linear(2.0),
          builder: (context) {
            hostContext = context;
            return const SizedBox();
          },
        ),
      );

      showKitBottomSheet<void>(
        context: hostContext,
        title: 'Tiêu đề dài để kiểm tra xuống dòng khi chữ phóng to',
        builder: (_) => const Text(
          'Nội dung mô tả chi tiết khá dài để xác nhận không bị tràn '
          'khung hình khi màn hình nhỏ và cỡ chữ phóng to gấp đôi.',
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(KitBottomSheet), findsOneWidget);
    });
  }
}
