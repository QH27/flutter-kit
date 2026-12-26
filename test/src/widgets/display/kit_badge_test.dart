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

  testWidgets('hiển thị count, maxCount+, showZero và ẩn khi count = 0', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitBadge(count: 0, child: Icon(Icons.notifications_outlined)),
      ),
    );
    expect(find.text('0'), findsNothing);

    await tester.pumpWidget(
      buildHarness(
        const KitBadge(
          count: 0,
          showZero: true,
          child: Icon(Icons.notifications_outlined),
        ),
      ),
    );
    expect(find.text('0'), findsOneWidget);

    await tester.pumpWidget(
      buildHarness(
        const KitBadge(
          count: 120,
          maxCount: 99,
          child: Icon(Icons.notifications_outlined),
        ),
      ),
    );
    expect(find.text('99+'), findsOneWidget);
  });

  testWidgets('hỗ trợ badge độc lập, label, chấm isDot và isVisible = false', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            KitBadge(label: 'Mới', semanticsLabel: 'Tính năng mới'),
            KitBadge(isDot: true, child: Icon(Icons.mail_outline)),
            KitBadge(
              label: 'Ẩn',
              isVisible: false,
              child: Icon(Icons.person_outline),
            ),
          ],
        ),
      ),
    );

    expect(find.text('Mới'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Tính năng mới')), findsOneWidget);
    expect(find.byIcon(Icons.mail_outline), findsOneWidget);
    expect(find.text('Ẩn'), findsNothing);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
  });

  testWidgets('5 tông màu ánh xạ đúng token màu trong theme', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        Wrap(
          children: const [
            KitBadge(label: '1', tone: KitBadgeTone.error),
            KitBadge(label: '2', tone: KitBadgeTone.primary),
            KitBadge(label: '3', tone: KitBadgeTone.success),
            KitBadge(label: '4', tone: KitBadgeTone.warning),
            KitBadge(label: '5', tone: KitBadgeTone.neutral),
          ],
        ),
      ),
    );

    final context = tester.element(find.byType(Wrap));
    final badges = tester.widgetList<Badge>(find.byType(Badge)).toList();
    expect(badges[0].backgroundColor, context.colorScheme.error);
    expect(badges[0].textColor, context.colorScheme.onError);
    expect(badges[1].backgroundColor, context.colorScheme.primary);
    expect(badges[1].textColor, context.colorScheme.onPrimary);
    expect(badges[2].backgroundColor, context.colors.success);
    expect(badges[2].textColor, context.colors.onSuccess);
    expect(badges[3].backgroundColor, context.colors.warning);
    expect(badges[3].textColor, context.colors.onWarning);
    expect(
      badges[4].backgroundColor,
      context.colorScheme.surfaceContainerHighest,
    );
    expect(badges[4].textColor, context.colorScheme.onSurfaceVariant);
  });

  test('assert các tham số xung đột hoặc không hợp lệ', () {
    expect(() => KitBadge(count: -1), throwsAssertionError);
    expect(() => KitBadge(count: 1, maxCount: 0), throwsAssertionError);
    expect(() => KitBadge(label: 'Mới', count: 2), throwsAssertionError);
    expect(() => KitBadge(isDot: true, label: 'Mới'), throwsAssertionError);
    expect(() => KitBadge(isDot: true, count: 1), throwsAssertionError);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitBadge(
            count: 7,
            tone: KitBadgeTone.success,
            child: Icon(Icons.inbox),
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitBadge));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('7'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: const [
            KitBadge(count: 999, child: Icon(Icons.notifications_outlined)),
            KitBadge(label: 'Cập nhật mới', tone: KitBadgeTone.primary),
          ],
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
