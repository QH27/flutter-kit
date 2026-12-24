import 'package:flutter/widget_previews.dart';
import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_kit/src/theme/kit_preview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('một annotation cho ra hai preview sáng và tối', () {
    const annotation = KitPreview(
      group: 'KitX',
      name: 'mặc định',
      size: Size(320, 100),
      textScaleFactor: 2,
    );

    final previews = annotation.transform();

    expect(previews.map((preview) => preview.name), [
      'mặc định, sáng',
      'mặc định, tối',
    ]);
    expect(previews.map((preview) => preview.brightness), [
      Brightness.light,
      Brightness.dark,
    ]);
    for (final preview in previews) {
      expect(preview.group, 'KitX');
      expect(preview.size, const Size(320, 100));
      expect(preview.textScaleFactor, 2);
    }
  });

  testWidgets('preview dùng KitTheme theo độ sáng đang chọn', (tester) async {
    const annotation = KitPreview(group: 'KitX', name: 'mặc định');

    for (final preview in annotation.transform()) {
      final Preview(:theme, :brightness) = preview;

      // Trình xem preview đặt độ sáng qua MediaQuery rồi gọi apply của theme.
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(
            platformBrightness: brightness ?? Brightness.light,
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (context) =>
                  theme?.call().apply(context, const SizedBox()) ??
                  const Placeholder(),
            ),
          ),
        ),
      );

      final context = tester.element(find.byType(SizedBox));
      expect(context.colorScheme.brightness, brightness);
      expect(context.spacing, same(KitSpacing.standard));
    }
  });
}
