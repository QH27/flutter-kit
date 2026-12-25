import 'dart:ui';

import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KitDateTimeX ngày, tuần, tháng', () {
    test('startOfDay và endOfDay giữ nguyên múi giờ local/UTC', () {
      final local = DateTime(2026, 12, 25, 14, 30, 45, 123, 456);
      expect(local.startOfDay, DateTime(2026, 12, 25));
      expect(local.endOfDay, DateTime(2026, 12, 25, 23, 59, 59, 999, 999));
      expect(local.startOfDay.isUtc, isFalse);

      final utc = DateTime.utc(2026, 12, 25, 14, 30);
      expect(utc.startOfDay, DateTime.utc(2026, 12, 25));
      expect(utc.endOfDay, DateTime.utc(2026, 12, 25, 23, 59, 59, 999, 999));
      expect(utc.startOfDay.isUtc, isTrue);
    });

    test('startOfWeek bắt đầu thứ Hai và endOfWeek kết thúc Chủ nhật', () {
      // 2026-12-25 là thứ Sáu (weekday == 5).
      final friday = DateTime(2026, 12, 25, 15, 0);
      expect(friday.startOfWeek, DateTime(2026, 12, 21));
      expect(friday.endOfWeek, DateTime(2026, 12, 27, 23, 59, 59, 999, 999));

      // Thứ Hai là ngày đầu tuần của chính nó.
      final monday = DateTime(2026, 12, 21, 8, 0);
      expect(monday.startOfWeek, DateTime(2026, 12, 21));
      expect(monday.endOfWeek, DateTime(2026, 12, 27, 23, 59, 59, 999, 999));

      // Chủ nhật thuộc tuần bắt đầu từ thứ Hai trước đó (vắt qua năm mới).
      final sunday = DateTime(2027, 1, 3, 20, 0);
      expect(sunday.startOfWeek, DateTime(2026, 12, 28));
      expect(sunday.endOfWeek, DateTime(2027, 1, 3, 23, 59, 59, 999, 999));
    });

    test(
      'startOfMonth và endOfMonth xử lý đúng năm nhuận và tháng 31 ngày',
      () {
        // Năm nhuận 2024: tháng 2 có 29 ngày.
        final leapFeb = DateTime(2024, 2, 15, 10, 0);
        expect(leapFeb.startOfMonth, DateTime(2024, 2, 1));
        expect(leapFeb.endOfMonth, DateTime(2024, 2, 29, 23, 59, 59, 999, 999));

        // Năm thường 2026: tháng 2 có 28 ngày.
        final normalFeb = DateTime(2026, 2, 10);
        expect(
          normalFeb.endOfMonth,
          DateTime(2026, 2, 28, 23, 59, 59, 999, 999),
        );

        // Tháng 12 vắt sang năm mới.
        final dec = DateTime.utc(2026, 12, 25, 9, 0);
        expect(dec.startOfMonth, DateTime.utc(2026, 12, 1));
        expect(
          dec.endOfMonth,
          DateTime.utc(2026, 12, 31, 23, 59, 59, 999, 999),
        );
      },
    );

    test('isSameDay so sánh đúng ngày bất kể giờ', () {
      final morning = DateTime(2026, 12, 25, 0, 1);
      final night = DateTime(2026, 12, 25, 23, 59);
      final nextDay = DateTime(2026, 12, 26, 0, 0);

      expect(morning.isSameDay(night), isTrue);
      expect(morning.isSameDay(nextDay), isFalse);
    });
  });

  group('KitDateTimeX.relativeTime', () {
    final base = DateTime.utc(2026, 12, 25, 12, 0, 0);
    const vi = Locale('vi');
    const en = Locale('en');

    test('tiếng Việt: vừa xong và các mốc quá khứ', () {
      expect(
        base
            .subtract(const Duration(seconds: 10))
            .relativeTime(locale: vi, now: base),
        'Vừa xong',
      );
      expect(
        base
            .subtract(const Duration(minutes: 3))
            .relativeTime(locale: vi, now: base),
        '3 phút trước',
      );
      expect(
        base
            .subtract(const Duration(hours: 2))
            .relativeTime(locale: vi, now: base),
        '2 giờ trước',
      );
      expect(
        base
            .subtract(const Duration(days: 5))
            .relativeTime(locale: vi, now: base),
        '5 ngày trước',
      );
      expect(
        base
            .subtract(const Duration(days: 14))
            .relativeTime(locale: vi, now: base),
        '2 tuần trước',
      );
      expect(
        base
            .subtract(const Duration(days: 65))
            .relativeTime(locale: vi, now: base),
        '2 tháng trước',
      );
      expect(
        base
            .subtract(const Duration(days: 400))
            .relativeTime(locale: vi, now: base),
        '1 năm trước',
      );
    });

    test('tiếng Anh: số ít, số nhiều và các mốc quá khứ', () {
      expect(
        base
            .subtract(const Duration(seconds: 44))
            .relativeTime(locale: en, now: base),
        'Just now',
      );
      expect(
        base
            .subtract(const Duration(minutes: 1))
            .relativeTime(locale: en, now: base),
        '1 minute ago',
      );
      expect(
        base
            .subtract(const Duration(minutes: 3))
            .relativeTime(locale: en, now: base),
        '3 minutes ago',
      );
      expect(
        base
            .subtract(const Duration(hours: 1))
            .relativeTime(locale: en, now: base),
        '1 hour ago',
      );
      expect(
        base
            .subtract(const Duration(days: 1))
            .relativeTime(locale: en, now: base),
        '1 day ago',
      );
      expect(
        base
            .subtract(const Duration(days: 21))
            .relativeTime(locale: en, now: base),
        '3 weeks ago',
      );
      expect(
        base
            .subtract(const Duration(days: 35))
            .relativeTime(locale: en, now: base),
        '1 month ago',
      );
      expect(
        base
            .subtract(const Duration(days: 800))
            .relativeTime(locale: en, now: base),
        '2 years ago',
      );
    });

    test('các mốc tương lai cho cả tiếng Việt và tiếng Anh', () {
      expect(
        base
            .add(const Duration(seconds: 20))
            .relativeTime(locale: vi, now: base),
        'Vừa xong',
      );
      expect(
        base
            .add(const Duration(minutes: 5))
            .relativeTime(locale: vi, now: base),
        'Trong 5 phút',
      );
      expect(
        base.add(const Duration(hours: 1)).relativeTime(locale: en, now: base),
        'In 1 hour',
      );
      expect(
        base.add(const Duration(days: 3)).relativeTime(locale: en, now: base),
        'In 3 days',
      );
    });

    test('locale ngoài vi và en dùng tiếng Anh', () {
      expect(
        base
            .subtract(const Duration(minutes: 4))
            .relativeTime(locale: const Locale('fr'), now: base),
        '4 minutes ago',
      );
    });
  });
}
