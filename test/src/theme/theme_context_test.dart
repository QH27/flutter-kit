import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

void main() {
  /// Trả về một context nằm dưới [theme].
  Future<BuildContext> pumpContext(
    WidgetTester tester, {
    required ThemeData theme,
    bool disableAnimations = false,
    bool reduceMotion = false,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
        child: Theme(data: theme, child: const SizedBox()),
      ),
    );
    return tester.element(find.byType(SizedBox));
  }

  group('ThemeData thiếu token', () {
    final getters = <String, Object Function(BuildContext)>{
      'KitColors': (context) => context.colors,
      'KitSpacing': (context) => context.spacing,
      'KitRadii': (context) => context.radii,
      'KitDurations': (context) => context.durations,
      'KitSprings': (context) => context.springs,
      'KitBreakpoints': (context) => context.breakpoints,
    };

    for (final MapEntry(key: token, value: read) in getters.entries) {
      // Bật giảm chuyển động cũng không được che việc thiếu token.
      for (final disableAnimations in [false, true]) {
        testWidgets('$token: getter ném StateError nêu tên token, '
            'disableAnimations: $disableAnimations', (tester) async {
          final context = await pumpContext(
            tester,
            theme: ThemeData(),
            disableAnimations: disableAnimations,
          );

          expect(
            () => read(context),
            throwsA(
              isA<StateError>().having(
                (error) => error.message,
                'message',
                contains(token),
              ),
            ),
          );
        });
      }
    }
  });

  testWidgets('getter trả token đã gắn trong theme', (tester) async {
    final context = await pumpContext(tester, theme: KitTheme.dark());

    expect(context.colorScheme.brightness, Brightness.dark);
    expect(context.textTheme.bodyMedium?.fontSize, isNotNull);
    expect(context.colors, same(KitColors.dark));
    expect(context.spacing, same(KitSpacing.standard));
    expect(context.radii, same(KitRadii.standard));
    expect(context.durations, same(KitDurations.standard));
    expect(context.springs, same(KitSprings.standard));
    expect(context.breakpoints, same(KitBreakpoints.standard));
    expect(context.reduceMotion, isFalse);
  });

  // Mỗi hệ điều hành báo giảm chuyển động bằng một cờ riêng.
  for (final (platform, disableAnimations, reduceMotion) in const [
    ('Android', true, false),
    ('iOS', false, true),
  ]) {
    testWidgets('$platform bật giảm chuyển động: mọi thời lượng là '
        'Duration.zero', (tester) async {
      final context = await pumpContext(
        tester,
        theme: KitTheme.light(),
        disableAnimations: disableAnimations,
        reduceMotion: reduceMotion,
      );

      expect(context.durations.fast, Duration.zero);
      expect(context.durations.normal, Duration.zero);
      expect(context.durations.slow, Duration.zero);
    });

    testWidgets('$platform bật giảm chuyển động: mọi spring là '
        'Motion.instant', (tester) async {
      final context = await pumpContext(
        tester,
        theme: KitTheme.light(),
        disableAnimations: disableAnimations,
        reduceMotion: reduceMotion,
      );

      expect(context.springs.fast, const Motion.instant());
      expect(context.springs.normal, const Motion.instant());
      expect(context.springs.slow, const Motion.instant());
    });
  }
}
