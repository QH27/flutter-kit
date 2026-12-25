import 'package:flutter/widgets.dart';
import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('KitContextX đọc đúng kích thước, padding, viewInsets và hướng', (
    tester,
  ) async {
    const mediaQueryData = MediaQueryData(
      size: Size(390, 844),
      viewPadding: EdgeInsets.only(top: 47, bottom: 34),
      viewInsets: EdgeInsets.only(bottom: 300),
    );

    await tester.pumpWidget(
      const MediaQuery(data: mediaQueryData, child: SizedBox()),
    );

    final context = tester.element(find.byType(SizedBox));
    expect(context.screenSize, const Size(390, 844));
    expect(context.screenWidth, 390);
    expect(context.screenHeight, 844);
    expect(context.viewPadding, const EdgeInsets.only(top: 47, bottom: 34));
    expect(context.viewInsets, const EdgeInsets.only(bottom: 300));
    expect(context.orientation, Orientation.portrait);
  });

  testWidgets('KitContextX báo hướng ngang khi rộng hơn cao', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(size: Size(844, 390)),
        child: SizedBox(),
      ),
    );

    final context = tester.element(find.byType(SizedBox));
    expect(context.orientation, Orientation.landscape);
  });
}
