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
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  testWidgets('gọi onPressed khi bấm nút', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      buildHarness(KitButton(label: 'Lưu', onPressed: () => tapped++)),
    );

    await tester.tap(find.byType(KitButton));
    expect(tapped, 1);
  });

  testWidgets('nút vô hiệu không gọi callback khi bấm', (tester) async {
    await tester.pumpWidget(
      buildHarness(const KitButton(label: 'Lưu', onPressed: null)),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('isLoading chặn bấm, giữ nguyên kích thước và báo semantics', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      buildHarness(KitButton(label: 'Lưu thay đổi', onPressed: () => tapped++)),
    );
    final normalSize = tester.getSize(find.byType(KitButton));

    await tester.pumpWidget(
      buildHarness(
        KitButton(
          label: 'Lưu thay đổi',
          isLoading: true,
          loadingSemanticsLabel: 'Đang lưu',
          onPressed: () => tapped++,
        ),
      ),
    );
    final loadingSize = tester.getSize(find.byType(KitButton));

    expect(loadingSize, normalSize);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.bySemanticsLabel('Đang lưu'), findsOneWidget);

    await tester.tap(find.byType(KitButton));
    expect(tapped, 0);
  });

  testWidgets('4 biến thể ánh xạ đúng sang widget Material 3', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            KitButton(label: 'Primary', onPressed: () {}),
            KitButton(
              label: 'Secondary',
              variant: KitButtonVariant.secondary,
              onPressed: () {},
            ),
            KitButton(
              label: 'Outlined',
              variant: KitButtonVariant.outlined,
              onPressed: () {},
            ),
            KitButton(
              label: 'Text',
              variant: KitButtonVariant.text,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );

    expect(find.byType(FilledButton), findsNWidgets(2));
    expect(find.byType(OutlinedButton), findsOneWidget);
    expect(find.byType(TextButton), findsOneWidget);
  });

  testWidgets('hỗ trợ icon và isExpanded', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        SizedBox(
          width: 240,
          child: KitButton(
            label: 'Gửi',
            icon: Icons.send,
            isExpanded: true,
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.send), findsOneWidget);
    expect(tester.getSize(find.byType(KitButton)).width, 240);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitButton(label: 'Lưu', icon: Icons.save, onPressed: () {}),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitButton));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Lưu'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        Padding(
          padding: const EdgeInsets.all(16),
          child: KitButton(
            label: 'Lưu toàn bộ thông tin tài khoản hiện tại',
            icon: Icons.save,
            isExpanded: true,
            onPressed: () {},
          ),
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
