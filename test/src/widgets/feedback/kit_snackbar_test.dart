import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildApp({
    required ThemeData theme,
    TextScaler textScaler = TextScaler.noScaling,
    required Widget Function(BuildContext context) builder,
  }) {
    return Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: textScaler),
        child: MaterialApp(
          theme: theme,
          home: Scaffold(body: Builder(builder: builder)),
        ),
      ),
    );
  }

  for (final (themeName, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    final colors = theme.extension<KitColors>();
    if (colors == null) {
      throw StateError('KitTheme thiếu KitColors');
    }

    for (final (type, expectedBg, expectedIcon) in [
      (
        KitSnackBarType.info,
        theme.colorScheme.inverseSurface,
        Icons.info_outline,
      ),
      (
        KitSnackBarType.success,
        colors.successContainer,
        Icons.check_circle_outline,
      ),
      (
        KitSnackBarType.error,
        theme.colorScheme.errorContainer,
        Icons.error_outline,
      ),
    ]) {
      testWidgets('kiểu ${type.name} dùng đúng màu nền ở theme $themeName', (
        tester,
      ) async {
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

        showKitSnackBar(
          context: hostContext,
          message: 'Thông báo ${type.name}',
          type: type,
        );
        await tester.pumpAndSettle();

        final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
        expect(snackBar.backgroundColor, expectedBg);
        expect(snackBar.behavior, SnackBarBehavior.floating);
        expect(find.text('Thông báo ${type.name}'), findsOneWidget);
        expect(find.byIcon(expectedIcon), findsOneWidget);
      });
    }
  }

  testWidgets('gọi onAction khi bấm nút hành động trên snackbar', (
    tester,
  ) async {
    var tapped = false;
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        theme: KitTheme.light(),
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitSnackBar(
      context: hostContext,
      message: 'Đã xoá mục',
      actionLabel: 'Hoàn tác',
      onAction: () => tapped = true,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hoàn tác'));
    await tester.pumpAndSettle();

    expect(tapped, isTrue);
  });

  testWidgets('truyền lệch actionLabel và onAction ném ArgumentError', (
    tester,
  ) async {
    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        theme: KitTheme.light(),
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    expect(
      () => showKitSnackBar(
        context: hostContext,
        message: 'Lỗi',
        actionLabel: 'Thử lại',
      ),
      throwsArgumentError,
    );
    expect(
      () => showKitSnackBar(
        context: hostContext,
        message: 'Lỗi',
        onAction: () {},
      ),
      throwsArgumentError,
    );
  });

  testWidgets('không tràn trên 320x568 với textScale 2.0', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    late BuildContext hostContext;

    await tester.pumpWidget(
      buildApp(
        theme: KitTheme.light(),
        textScaler: const TextScaler.linear(2.0),
        builder: (context) {
          hostContext = context;
          return const SizedBox();
        },
      ),
    );

    showKitSnackBar(
      context: hostContext,
      message:
          'Nội dung thông báo dài để kiểm tra tự xuống dòng trên màn hình nhỏ',
      type: KitSnackBarType.success,
      actionLabel: 'Xem',
      onAction: () {},
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(SnackBar), findsOneWidget);
  });
}
