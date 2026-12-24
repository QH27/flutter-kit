import 'package:example/gallery/gallery_page.dart';
import 'package:example/gallery/theme/kit_theme_page.dart';
import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../pump_app.dart';

void main() {
  bool isChipSelected(WidgetTester tester, String label) => tester
      .widget<FilterChip>(find.widgetWithText(FilterChip, label))
      .selected;

  Set<double> selectedTextScale(WidgetTester tester) => tester
      .widget<SegmentedButton<double>>(find.byType(SegmentedButton<double>))
      .selected;

  testWidgets('công tắc nền tối đổi theme sang tối rồi về sáng', (
    tester,
  ) async {
    await pumpApp(tester);
    final context = tester.element(find.byType(GalleryPage));
    expect(Theme.brightnessOf(context), Brightness.light);
    expect(isChipSelected(tester, 'Nền tối'), isFalse);

    await tester.tap(find.text('Nền tối'));
    await tester.pumpAndSettle();
    expect(Theme.brightnessOf(context), Brightness.dark);
    expect(context.colors, KitColors.dark);
    expect(isChipSelected(tester, 'Nền tối'), isTrue);

    await tester.tap(find.text('Nền tối'));
    await tester.pumpAndSettle();
    expect(Theme.brightnessOf(context), Brightness.light);
    expect(context.colors, KitColors.light);
  });

  testWidgets('chọn cỡ chữ thì chữ trong trang to theo', (tester) async {
    await pumpApp(tester);
    final text = find.text('KitTheme');
    final height = tester.getSize(text).height;
    expect(selectedTextScale(tester), {1.0});

    for (final scale in [1.5, 2.0, 1.0]) {
      await tester.tap(find.text('$scale'));
      await tester.pumpAndSettle();
      expect(tester.getSize(text).height, moreOrLessEquals(height * scale));
      expect(selectedTextScale(tester), {scale});
    }
  });

  testWidgets('công tắc giảm chuyển động đưa thời lượng về 0', (tester) async {
    await pumpApp(tester);
    final context = tester.element(find.byType(GalleryPage));
    expect(context.durations, KitDurations.standard);
    expect(isChipSelected(tester, 'Giảm chuyển động'), isFalse);

    await tester.tap(find.text('Giảm chuyển động'));
    await tester.pumpAndSettle();
    expect(context.durations, KitDurations.instant);
    expect(isChipSelected(tester, 'Giảm chuyển động'), isTrue);

    await tester.tap(find.text('Giảm chuyển động'));
    await tester.pumpAndSettle();
    expect(context.durations, KitDurations.standard);
  });

  testWidgets('chưa bấm gì thì theo cài đặt máy, bấm rồi thì theo gallery', (
    tester,
  ) async {
    tester.platformDispatcher
      ..platformBrightnessTestValue = Brightness.dark
      ..textScaleFactorTestValue = 1.5
      ..accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
        disableAnimations: true,
      );
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await pumpApp(tester);
    final context = tester.element(find.byType(GalleryPage));

    expect(Theme.brightnessOf(context), Brightness.dark);
    expect(isChipSelected(tester, 'Nền tối'), isTrue);
    expect(isChipSelected(tester, 'Giảm chuyển động'), isTrue);
    expect(selectedTextScale(tester), {1.5});

    await tester.tap(find.text('Nền tối'));
    await tester.tap(find.text('Giảm chuyển động'));
    await tester.tap(find.text('1.0'));
    await tester.pumpAndSettle();

    expect(Theme.brightnessOf(context), Brightness.light);
    expect(context.durations, KitDurations.standard);
    expect(MediaQuery.textScalerOf(context), TextScaler.noScaling);
  });

  testWidgets('iPhone bật giảm chuyển động: công tắc đang bật và tắt được', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(reduceMotion: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pumpApp(tester);
    final context = tester.element(find.byType(GalleryPage));
    expect(isChipSelected(tester, 'Giảm chuyển động'), isTrue);
    expect(context.durations, KitDurations.instant);

    await tester.tap(find.text('Giảm chuyển động'));
    await tester.pumpAndSettle();
    expect(isChipSelected(tester, 'Giảm chuyển động'), isFalse);
    expect(context.durations, KitDurations.standard);
  });

  testWidgets('lựa chọn giữ nguyên ở trang khác và trong bottom sheet', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Nền tối'));
    await tester.tap(find.text('Giảm chuyển động'));
    await tester.tap(find.text('2.0'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('KitTheme'));
    await tester.pumpAndSettle();
    expect(isChipSelected(tester, 'Nền tối'), isTrue);
    expect(isChipSelected(tester, 'Giảm chuyển động'), isTrue);
    expect(selectedTextScale(tester), {2.0});

    showModalBottomSheet<void>(
      context: tester.element(find.byType(KitThemePage)),
      builder: (_) => const Text('bottom sheet'),
    );
    await tester.pumpAndSettle();
    final context = tester.element(find.text('bottom sheet'));
    expect(Theme.brightnessOf(context), Brightness.dark);
    expect(context.durations, KitDurations.instant);
    expect(MediaQuery.textScalerOf(context), const TextScaler.linear(2));
  });

  for (final locale in const [Locale('vi'), Locale('en')]) {
    testWidgets('màn hình 320 × 568, chữ 2.0, $locale: không tràn', (
      tester,
    ) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pumpApp(tester, locale: locale);

      await tester.tap(find.text('2.0'));
      await tester.pumpAndSettle();

      expect(selectedTextScale(tester), {2.0});
    });
  }
}
