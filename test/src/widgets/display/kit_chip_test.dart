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

  testWidgets('KitChip.action gọi onPressed khi enabled', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      buildHarness(KitChip.action(label: 'Chia sẻ', onPressed: () => tapped++)),
    );

    expect(find.byType(ActionChip), findsOneWidget);
    await tester.tap(find.byType(KitChip));
    expect(tapped, 1);
  });

  testWidgets('KitChip.filter và KitChip.choice cập nhật trạng thái chọn', (
    tester,
  ) async {
    bool? filterSelected;
    bool? choiceSelected;

    await tester.pumpWidget(
      buildHarness(
        Wrap(
          children: [
            KitChip.filter(
              label: 'Lọc',
              selected: false,
              onSelected: (value) => filterSelected = value,
            ),
            KitChip.choice(
              label: 'Chọn',
              selected: true,
              onSelected: (value) => choiceSelected = value,
            ),
          ],
        ),
      ),
    );

    expect(find.byType(FilterChip), findsOneWidget);
    expect(find.byType(ChoiceChip), findsOneWidget);

    await tester.tap(find.text('Lọc'));
    await tester.tap(find.text('Chọn'));
    expect(filterSelected, isTrue);
    expect(choiceSelected, isFalse);
  });

  testWidgets('KitChip.input hỗ trợ chọn và xóa', (tester) async {
    bool? selectedValue;
    var deleted = 0;

    await tester.pumpWidget(
      buildHarness(
        KitChip.input(
          label: 'Flutter',
          selected: false,
          onSelected: (value) => selectedValue = value,
          onDeleted: () => deleted++,
          deleteButtonTooltipMessage: 'Xóa thẻ Flutter',
        ),
      ),
    );

    expect(find.byType(InputChip), findsOneWidget);
    await tester.tap(find.text('Flutter'));
    expect(selectedValue, isTrue);

    await tester.tap(find.byTooltip('Xóa thẻ Flutter'));
    expect(deleted, 1);
  });

  testWidgets('trạng thái enabled = false chặn toàn bộ callback', (
    tester,
  ) async {
    var actionTapped = 0;
    var filterChanged = 0;
    var choiceChanged = 0;
    var inputDeleted = 0;

    await tester.pumpWidget(
      buildHarness(
        Wrap(
          children: [
            KitChip.action(
              label: 'Action',
              enabled: false,
              onPressed: () => actionTapped++,
            ),
            KitChip.filter(
              label: 'Filter',
              selected: true,
              enabled: false,
              onSelected: (_) => filterChanged++,
            ),
            KitChip.choice(
              label: 'Choice',
              selected: false,
              enabled: false,
              onSelected: (_) => choiceChanged++,
            ),
            KitChip.input(
              label: 'Input',
              enabled: false,
              onDeleted: () => inputDeleted++,
              deleteButtonTooltipMessage: 'Xóa Input',
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.text('Action'), warnIfMissed: false);
    await tester.tap(find.text('Filter'), warnIfMissed: false);
    await tester.tap(find.text('Choice'), warnIfMissed: false);
    final disabledDeleteIcon = find.descendant(
      of: find.byType(InputChip),
      matching: find.byType(Icon),
    );
    expect(disabledDeleteIcon, findsOneWidget);
    await tester.tap(disabledDeleteIcon, warnIfMissed: false);

    expect(actionTapped, 0);
    expect(filterChanged, 0);
    expect(choiceChanged, 0);
    expect(inputDeleted, 0);
  });

  test('KitChip.input assert khi truyền đồng thời onPressed và onSelected', () {
    expect(
      () => KitChip.input(
        label: 'Xung đột',
        onPressed: () {},
        onSelected: (_) {},
      ),
      throwsAssertionError,
    );
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitChip.filter(label: 'Ưu đãi', selected: true, onSelected: (_) {}),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitChip));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Ưu đãi'), findsOneWidget);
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
          spacing: 8,
          runSpacing: 8,
          children: [
            KitChip.action(label: 'Chia sẻ', onPressed: () {}),
            KitChip.filter(
              label: 'Đang khuyến mãi',
              selected: true,
              onSelected: (_) {},
            ),
            KitChip.input(label: 'Flutter Kit', onDeleted: () {}),
          ],
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
