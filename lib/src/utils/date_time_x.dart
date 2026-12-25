import 'dart:ui';

/// Tiện ích ngày, tuần, tháng và thời gian tương đối cho [DateTime].
extension KitDateTimeX on DateTime {
  /// Thời điểm đầu ngày (`00:00:00.000`), giữ nguyên cờ `isUtc`.
  DateTime get startOfDay => _build(year, month, day);

  /// Thời điểm cuối ngày (`23:59:59.999999`), giữ nguyên cờ `isUtc`.
  DateTime get endOfDay => _build(year, month, day, 23, 59, 59, 999, 999);

  /// Thời điểm đầu tuần (thứ Hai, `00:00:00.000`), giữ nguyên cờ `isUtc`.
  DateTime get startOfWeek =>
      _build(year, month, day - (weekday - DateTime.monday));

  /// Thời điểm cuối tuần (Chủ nhật, `23:59:59.999999`), giữ nguyên cờ `isUtc`.
  DateTime get endOfWeek => _build(
    year,
    month,
    day + (DateTime.sunday - weekday),
    23,
    59,
    59,
    999,
    999,
  );

  /// Thời điểm đầu tháng (`00:00:00.000` ngày 1), giữ nguyên cờ `isUtc`.
  DateTime get startOfMonth => _build(year, month, 1);

  /// Thời điểm cuối tháng (`23:59:59.999999` ngày cuối), giữ nguyên cờ `isUtc`.
  DateTime get endOfMonth => _build(year, month + 1, 0, 23, 59, 59, 999, 999);

  /// Trả `true` nếu cùng năm, tháng, ngày với [other].
  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// Chuỗi thời gian tương đối so với [now] (mặc định thời điểm hiện tại).
  ///
  /// Hỗ trợ tiếng Việt (`vi`) và tiếng Anh (`en`); locale khác dùng tiếng Anh.
  String relativeTime({required Locale locale, DateTime? now}) {
    final reference = now ?? (isUtc ? DateTime.now().toUtc() : DateTime.now());
    final diff = reference.difference(this);
    final isFuture = diff.isNegative;
    final abs = diff.abs();
    final isVi = locale.languageCode == 'vi';

    if (abs.inSeconds < 45) {
      return isVi ? 'Vừa xong' : 'Just now';
    }

    final (int count, String viUnit, String enUnit) = switch (abs) {
      Duration(inMinutes: < 60) => (
        abs.inMinutes < 1 ? 1 : abs.inMinutes,
        'phút',
        'minute',
      ),
      Duration(inHours: < 24) => (abs.inHours, 'giờ', 'hour'),
      Duration(inDays: < 7) => (abs.inDays, 'ngày', 'day'),
      Duration(inDays: < 30) => (abs.inDays ~/ 7, 'tuần', 'week'),
      Duration(inDays: < 365) => (abs.inDays ~/ 30, 'tháng', 'month'),
      _ => (abs.inDays ~/ 365, 'năm', 'year'),
    };

    if (isVi) {
      return isFuture ? 'Trong $count $viUnit' : '$count $viUnit trước';
    }
    final unit = count == 1 ? enUnit : '${enUnit}s';
    return isFuture ? 'In $count $unit' : '$count $unit ago';
  }

  DateTime _build(
    int year,
    int month,
    int day, [
    int hour = 0,
    int minute = 0,
    int second = 0,
    int millisecond = 0,
    int microsecond = 0,
  ]) => isUtc
      ? DateTime.utc(
          year,
          month,
          day,
          hour,
          minute,
          second,
          millisecond,
          microsecond,
        )
      : DateTime(
          year,
          month,
          day,
          hour,
          minute,
          second,
          millisecond,
          microsecond,
        );
}
