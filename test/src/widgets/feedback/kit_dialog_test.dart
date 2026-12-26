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

  testWidgets('showKitConfirmDialog trả về true khi bấm xác nhận', (
    tester,
  ) async {
    bool? result;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitConfirmDialog(
      context: hostContext,
      title: 'Lưu thay đổi?',
      message: 'Xác nhận lưu dữ liệu hiện tại.',
      confirmLabel: 'Lưu',
      cancelLabel: 'Huỷ',
    ).then((value) => result = value);

    await tester.pumpAndSettle();
    expect(find.text('Lưu thay đổi?'), findsOneWidget);

    await tester.tap(find.text('Lưu'));
    await tester.pumpAndSettle();

    expect(result, isTrue);
    expect(find.byType(KitDialog), findsNothing);
  });

  testWidgets('showKitConfirmDialog trả về false khi bấm huỷ', (tester) async {
    bool? result;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitConfirmDialog(
      context: hostContext,
      title: 'Lưu thay đổi?',
      message: 'Xác nhận lưu dữ liệu hiện tại.',
      confirmLabel: 'Lưu',
      cancelLabel: 'Huỷ',
    ).then((value) => result = value);

    await tester.pumpAndSettle();
    await tester.tap(find.text('Huỷ'));
    await tester.pumpAndSettle();

    expect(result, isFalse);
  });

  testWidgets('chạm barrier trả về false khi barrierDismissible là true', (
    tester,
  ) async {
    bool? result;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitConfirmDialog(
      context: hostContext,
      title: 'Xác nhận',
      message: 'Thông điệp.',
      confirmLabel: 'Đồng ý',
      cancelLabel: 'Huỷ',
    ).then((value) => result = value);

    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(result, isFalse);
    expect(find.byType(KitDialog), findsNothing);
  });

  testWidgets('barrierDismissible false chặn chạm barrier', (tester) async {
    bool? result;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitConfirmDialog(
      context: hostContext,
      title: 'Bắt buộc',
      message: 'Không thể đóng bằng nền ngoài.',
      confirmLabel: 'Đồng ý',
      cancelLabel: 'Huỷ',
      barrierDismissible: false,
    ).then((value) => result = value);

    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.byType(KitDialog), findsOneWidget);
    expect(result, isNull);

    await tester.tap(find.text('Huỷ'));
    await tester.pumpAndSettle();
    expect(result, isFalse);
  });

  testWidgets('nút destructive dùng colorScheme.error và onError', (
    tester,
  ) async {
    final theme = KitTheme.light();
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        theme: theme,
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitConfirmDialog(
      context: hostContext,
      title: 'Xoá mục?',
      message: 'Không thể hoàn tác.',
      confirmLabel: 'Xoá',
      cancelLabel: 'Huỷ',
      isDestructive: true,
    );
    await tester.pumpAndSettle();

    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Xoá'),
    );
    expect(button.style?.backgroundColor?.resolve({}), theme.colorScheme.error);
    expect(
      button.style?.foregroundColor?.resolve({}),
      theme.colorScheme.onError,
    );
  });

  testWidgets('showKitAlertDialog đóng khi bấm nút OK', (tester) async {
    var closed = false;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitAlertDialog(
      context: hostContext,
      title: 'Thông báo',
      message: 'Đã xử lý xong.',
      okLabel: 'Đóng',
    ).then((_) => closed = true);

    await tester.pumpAndSettle();
    expect(find.text('Thông báo'), findsOneWidget);

    await tester.tap(find.text('Đóng'));
    await tester.pumpAndSettle();

    expect(closed, isTrue);
    expect(find.byType(KitDialog), findsNothing);
  });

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

      showKitConfirmDialog(
        context: hostContext,
        title: 'Tiêu đề xác nhận dài để kiểm tra xuống dòng',
        message:
            'Nội dung thông báo khá dài để kiểm tra cuộn an toàn ở '
            'màn hình nhỏ và cỡ chữ phóng to gấp đôi.',
        confirmLabel: 'Xác nhận',
        cancelLabel: 'Huỷ',
        isDestructive: true,
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(KitDialog), findsOneWidget);
    });
  }
}
