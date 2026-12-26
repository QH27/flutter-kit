import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Kiểu hiển thị biểu đồ của [KitChart].
enum KitChartType { line, bar }

/// Một điểm dữ liệu trong [KitChart].
class KitChartPoint {
  const KitChartPoint({required this.label, required this.value, this.color});

  /// Nhãn hiển thị trên trục X.
  final String label;

  /// Giá trị số hữu hạn của điểm dữ liệu.
  final double value;

  /// Màu tùy chỉnh ghi đè màu chính (chủ yếu áp dụng cho cột hoặc chấm điểm).
  final Color? color;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KitChartPoint &&
          other.label == label &&
          other.value == value &&
          other.color == color;

  @override
  int get hashCode => Object.hash(label, value, color);
}

/// Thang đo trục Y và các mốc chia lưới đã chuẩn hóa cho [KitChart].
class KitChartScale {
  const KitChartScale({
    required this.minValue,
    required this.maxValue,
    required this.step,
    required this.ticks,
  });

  /// Tính thang đo an toàn từ danh sách [values] và số khoảng lưới mong muốn.
  ///
  /// Ném [AssertionError] trong chế độ debug khi [gridLines] nhỏ hơn 1 hoặc
  /// có giá trị không hữu hạn (`NaN`, vô cực).
  factory KitChartScale.compute(
    List<double> values, {
    int gridLines = 4,
    bool includeZero = true,
  }) {
    assert(gridLines >= 1, 'gridLines phải lớn hơn hoặc bằng 1.');
    assert(
      values.every((value) => value.isFinite),
      'Mọi giá trị biểu đồ phải hữu hạn.',
    );

    if (values.isEmpty) {
      return _unitScale(gridLines);
    }

    var rawMin = values.first;
    var rawMax = values.first;
    for (var i = 1; i < values.length; i++) {
      final value = values[i];
      if (value < rawMin) rawMin = value;
      if (value > rawMax) rawMax = value;
    }

    if (includeZero) {
      if (rawMin > 0) rawMin = 0;
      if (rawMax < 0) rawMax = 0;
    }

    if (rawMin == 0 && rawMax == 0) {
      return _unitScale(gridLines);
    }

    if (rawMax == rawMin) {
      if (rawMax > 0) {
        rawMin = 0;
      } else {
        rawMax = 0;
      }
    }

    final rawRange = rawMax - rawMin;
    final roughStep = rawRange / gridLines;
    final step = _niceStep(roughStep);
    final minValue = _cleanZero((rawMin / step).floor() * step);
    final maxValue = _cleanZero((rawMax / step).ceil() * step);

    final intervalCount = ((maxValue - minValue) / step).round();
    final safeCount = intervalCount < 1 ? 1 : intervalCount;
    final ticks = <double>[
      for (var i = 0; i <= safeCount; i++)
        _cleanZero(i == safeCount ? maxValue : minValue + step * i),
    ];

    return KitChartScale(
      minValue: minValue,
      maxValue: _cleanZero(minValue + step * safeCount),
      step: step,
      ticks: ticks,
    );
  }

  /// Giá trị nhỏ nhất của trục Y.
  final double minValue;

  /// Giá trị lớn nhất của trục Y.
  final double maxValue;

  /// Khoảng cách giữa hai mốc liên tiếp.
  final double step;

  /// Danh sách mốc giá trị tăng dần trên trục Y.
  final List<double> ticks;

  /// Độ rộng khoảng giá trị `[minValue, maxValue]`.
  double get range => maxValue - minValue;

  /// Quy đổi [value] về tỷ lệ `[0, 1]` tính từ đáy lên đỉnh trục Y.
  double normalize(double value) =>
      range <= 0 ? 0.0 : ((value - minValue) / range).clamp(0.0, 1.0);

  static KitChartScale _unitScale(int gridLines) {
    final step = 1.0 / gridLines;
    final ticks = <double>[
      for (var i = 0; i <= gridLines; i++) i == gridLines ? 1.0 : i * step,
    ];
    return KitChartScale(
      minValue: 0.0,
      maxValue: 1.0,
      step: step,
      ticks: ticks,
    );
  }

  static double _niceStep(double roughStep) {
    if (!roughStep.isFinite || roughStep <= 0) return 1.0;
    final exponent = (math.log(roughStep) / math.ln10).floor();
    var magnitude = math.pow(10, exponent).toDouble();
    if (!magnitude.isFinite || magnitude <= 0) magnitude = 1.0;
    final fraction = roughStep / magnitude;
    final double niceFraction;
    if (fraction <= 1) {
      niceFraction = 1;
    } else if (fraction <= 2) {
      niceFraction = 2;
    } else if (fraction <= 2.5) {
      niceFraction = 2.5;
    } else if (fraction <= 5) {
      niceFraction = 5;
    } else {
      niceFraction = 10;
    }
    final result = niceFraction * magnitude;
    return result.isFinite && result > 0 ? result : 1.0;
  }

  static double _cleanZero(double value) => value == 0 ? 0.0 : value;
}

/// Biểu đồ đường và cột thuần Flutter vẽ bằng [CustomPainter].
class KitChart extends StatelessWidget {
  const KitChart({
    super.key,
    required this.points,
    this.type = KitChartType.line,
    this.height = 200,
    this.emptyWidget,
    this.showGrid = true,
    this.showLabels = true,
    this.showValues = false,
    this.fillArea = true,
    this.gridLines = 4,
    this.formatValue,
    this.formatAxisValue,
    this.semanticsLabel,
  }) : assert(height > 0, 'height phải lớn hơn 0.'),
       assert(gridLines >= 1, 'gridLines phải lớn hơn hoặc bằng 1.');

  /// Danh sách điểm dữ liệu cần vẽ.
  final List<KitChartPoint> points;

  /// Kiểu biểu đồ (đường hoặc cột).
  final KitChartType type;

  /// Chiều cao cố định của khung biểu đồ.
  final double height;

  /// Widget hiển thị khi [points] rỗng.
  final Widget? emptyWidget;

  /// Hiển thị đường lưới ngang.
  final bool showGrid;

  /// Hiển thị nhãn trục X và trục Y.
  final bool showLabels;

  /// Hiển thị nhãn giá trị tại từng điểm hoặc cột.
  final bool showValues;

  /// Tô vùng gradient bên dưới đường biểu đồ khi [type] là [KitChartType.line].
  final bool fillArea;

  /// Số khoảng chia lưới mong muốn trên trục Y.
  final int gridLines;

  /// Hàm định dạng nhãn giá trị tại điểm/cột.
  final String Function(double value)? formatValue;

  /// Hàm định dạng nhãn mốc trục Y.
  final String Function(double value)? formatAxisValue;

  /// Nhãn semantics mô tả nội dung biểu đồ cho trình đọc màn hình.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    assert(
      points.every((point) => point.value.isFinite),
      'Mọi giá trị trong points phải hữu hạn.',
    );

    if (points.isEmpty) {
      final empty = emptyWidget;
      if (empty == null) {
        return semanticsLabel == null
            ? const SizedBox.shrink()
            : Semantics(label: semanticsLabel, child: const SizedBox.shrink());
      }
      final placeholder = SizedBox(
        height: height,
        width: double.infinity,
        child: Center(child: empty),
      );
      if (semanticsLabel == null) return placeholder;
      return Semantics(label: semanticsLabel, child: placeholder);
    }

    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final spacing = context.spacing;
    final radii = context.radii;
    final baseLabelStyle = textTheme.labelSmall ?? const TextStyle();

    final painter = _KitChartPainter(
      points: points,
      type: type,
      showGrid: showGrid,
      showLabels: showLabels,
      showValues: showValues,
      fillArea: fillArea,
      gridLines: gridLines,
      formatValue: formatValue,
      formatAxisValue: formatAxisValue,
      primaryColor: colorScheme.primary,
      surfaceColor: colorScheme.surface,
      gridColor: colorScheme.outlineVariant.withValues(alpha: 0.6),
      axisColor: colorScheme.outlineVariant,
      labelStyle: baseLabelStyle.copyWith(color: colorScheme.onSurfaceVariant),
      valueStyle: baseLabelStyle.copyWith(color: colorScheme.onSurface),
      spacingXs: spacing.xs,
      spacingSm: spacing.sm,
      spacingMd: spacing.md,
      spacingXl: spacing.xl,
      barRadius: radii.xs,
      textScaler: MediaQuery.textScalerOf(context),
      textDirection: Directionality.of(context),
    );

    final chart = SizedBox(
      height: height,
      width: double.infinity,
      child: RepaintBoundary(child: CustomPaint(painter: painter)),
    );

    if (semanticsLabel == null) return chart;
    return Semantics(label: semanticsLabel, image: true, child: chart);
  }
}

class _KitChartPainter extends CustomPainter {
  const _KitChartPainter({
    required this.points,
    required this.type,
    required this.showGrid,
    required this.showLabels,
    required this.showValues,
    required this.fillArea,
    required this.gridLines,
    required this.formatValue,
    required this.formatAxisValue,
    required this.primaryColor,
    required this.surfaceColor,
    required this.gridColor,
    required this.axisColor,
    required this.labelStyle,
    required this.valueStyle,
    required this.spacingXs,
    required this.spacingSm,
    required this.spacingMd,
    required this.spacingXl,
    required this.barRadius,
    required this.textScaler,
    required this.textDirection,
  });

  final List<KitChartPoint> points;
  final KitChartType type;
  final bool showGrid;
  final bool showLabels;
  final bool showValues;
  final bool fillArea;
  final int gridLines;
  final String Function(double value)? formatValue;
  final String Function(double value)? formatAxisValue;
  final Color primaryColor;
  final Color surfaceColor;
  final Color gridColor;
  final Color axisColor;
  final TextStyle labelStyle;
  final TextStyle valueStyle;
  final double spacingXs;
  final double spacingSm;
  final double spacingMd;
  final double spacingXl;
  final double barRadius;
  final TextScaler textScaler;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0 || points.isEmpty) return;

    final painters = <TextPainter>[];
    TextPainter layoutText(String text, TextStyle style, {double? maxWidth}) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: textDirection,
        textScaler: textScaler,
        maxLines: 1,
        ellipsis: maxWidth != null ? '…' : null,
      );
      painters.add(painter);
      painter.layout(maxWidth: maxWidth ?? double.infinity);
      return painter;
    }

    try {
      final values = [for (final point in points) point.value];
      final scale = KitChartScale.compute(values, gridLines: gridLines);
      final axisFormatter = formatAxisValue ?? _defaultFormatValue;
      final valueFormatter = formatValue ?? _defaultFormatValue;
      final hasNegative = values.any((value) => value < 0);
      final dotRadius = points.length == 1 ? spacingXs : spacingXs * 0.75;
      final lineStrokeWidth = spacingXs / 2;

      var maxYLabelWidth = 0.0;
      var maxYLabelHeight = 0.0;
      final yPainters = <TextPainter>[];
      if (showLabels) {
        for (final tick in scale.ticks) {
          final painter = layoutText(axisFormatter(tick), labelStyle);
          yPainters.add(painter);
          if (painter.width > maxYLabelWidth) maxYLabelWidth = painter.width;
          if (painter.height > maxYLabelHeight) {
            maxYLabelHeight = painter.height;
          }
        }
      }

      var maxXLabelWidth = 0.0;
      var maxXLabelHeight = 0.0;
      final xPainters = <TextPainter>[];
      if (showLabels) {
        for (final point in points) {
          final painter = layoutText(point.label, labelStyle);
          xPainters.add(painter);
          if (painter.width > maxXLabelWidth) maxXLabelWidth = painter.width;
          if (painter.height > maxXLabelHeight) {
            maxXLabelHeight = painter.height;
          }
        }
      }

      var maxValueLabelHeight = 0.0;
      final valuePainters = <TextPainter>[];
      if (showValues) {
        for (final point in points) {
          final painter = layoutText(valueFormatter(point.value), valueStyle);
          valuePainters.add(painter);
          if (painter.height > maxValueLabelHeight) {
            maxValueLabelHeight = painter.height;
          }
        }
      }

      final labelGap = spacingSm;
      final valueGap = spacingXs;
      final valueOffset = type == KitChartType.line
          ? dotRadius + valueGap
          : valueGap;

      final rawLeft = showLabels ? maxYLabelWidth + labelGap : spacingSm;
      final rawRight =
          showLabels && type == KitChartType.line && points.length > 1
          ? math.max(
              spacingSm,
              math.min(xPainters.last.width / 2, size.width * 0.15),
            )
          : spacingSm;
      final rawTop = showValues
          ? math.max(maxYLabelHeight / 2, maxValueLabelHeight + valueOffset)
          : showLabels
          ? math.max(spacingXs, maxYLabelHeight / 2)
          : spacingSm;

      final double rawBottom;
      if (showValues && hasNegative && showLabels) {
        rawBottom =
            maxValueLabelHeight + valueOffset + maxXLabelHeight + labelGap;
      } else if (showValues && hasNegative) {
        rawBottom = maxValueLabelHeight + valueOffset + spacingXs;
      } else if (showLabels) {
        rawBottom = maxXLabelHeight + labelGap;
      } else {
        rawBottom = spacingSm;
      }

      final maxHorizontalPadding = math.max(0.0, size.width - 1.0);
      final totalRawH = rawLeft + rawRight;
      final hScale = totalRawH > maxHorizontalPadding && totalRawH > 0
          ? maxHorizontalPadding / totalRawH
          : 1.0;
      final leftPadding = rawLeft * hScale;
      final rightPadding = rawRight * hScale;

      final maxVerticalPadding = math.max(0.0, size.height - 1.0);
      final totalRawV = rawTop + rawBottom;
      final vScale = totalRawV > maxVerticalPadding && totalRawV > 0
          ? maxVerticalPadding / totalRawV
          : 1.0;
      final topPadding = rawTop * vScale;
      final bottomPadding = rawBottom * vScale;

      final plotRect = Rect.fromLTRB(
        leftPadding,
        topPadding,
        size.width - rightPadding,
        size.height - bottomPadding,
      );

      double yFor(double value) =>
          plotRect.bottom - scale.normalize(value) * plotRect.height;

      final slotWidth = plotRect.width / points.length;
      double xFor(int index) {
        if (type == KitChartType.bar) {
          return plotRect.left + slotWidth * (index + 0.5);
        }
        if (points.length == 1) {
          return plotRect.center.dx;
        }
        return plotRect.left + (plotRect.width * index) / (points.length - 1);
      }

      final zeroY = yFor(0.0);
      final crossesZero = scale.minValue < 0 && scale.maxValue > 0;
      final gridPaint = Paint()
        ..color = gridColor
        ..strokeWidth = 1.0
        ..style = PaintingStyle.stroke;
      final axisPaint = Paint()
        ..color = axisColor
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      if (showGrid) {
        for (final tick in scale.ticks) {
          final y = yFor(tick);
          final isZero = tick.abs() <= scale.step * 1e-9;
          final paint = (isZero && (crossesZero || type == KitChartType.bar))
              ? axisPaint
              : gridPaint;
          canvas.drawLine(
            Offset(plotRect.left, y),
            Offset(plotRect.right, y),
            paint,
          );
        }
      } else if (crossesZero) {
        canvas.drawLine(
          Offset(plotRect.left, zeroY),
          Offset(plotRect.right, zeroY),
          axisPaint,
        );
      }

      if (showLabels) {
        final availableYWidth = leftPadding - labelGap;
        if (availableYWidth >= 1.0) {
          var lastDrawnTop = double.infinity;
          for (var i = 0; i < scale.ticks.length; i++) {
            final tick = scale.ticks[i];
            final original = yPainters[i];
            final painter = original.width > availableYWidth
                ? layoutText(
                    axisFormatter(tick),
                    labelStyle,
                    maxWidth: availableYWidth,
                  )
                : original;
            final y = yFor(tick);
            final dy = (y - painter.height / 2)
                .clamp(0.0, math.max(0.0, size.height - painter.height))
                .toDouble();
            if (dy + painter.height + spacingXs / 2 > lastDrawnTop) {
              continue;
            }
            final dx = math.max(0.0, availableYWidth - painter.width);
            painter.paint(canvas, Offset(dx, dy));
            lastDrawnTop = dy;
          }
        }
      }

      if (type == KitChartType.line) {
        _paintLine(
          canvas,
          plotRect,
          zeroY,
          xFor,
          yFor,
          lineStrokeWidth,
          dotRadius,
        );
      } else {
        _paintBars(canvas, plotRect, zeroY, slotWidth, xFor, yFor);
      }

      if (showValues &&
          plotRect.width >= spacingMd &&
          plotRect.height >= spacingMd + spacingSm) {
        final minY = 0.0;
        final maxYForNegative = showLabels
            ? math.max(0.0, size.height - maxXLabelHeight - spacingXs)
            : size.height;
        var lastDrawnRight = double.negativeInfinity;
        for (var i = 0; i < points.length; i++) {
          final point = points[i];
          final painter = valuePainters[i];
          final cx = xFor(i);
          final valueY = yFor(point.value);
          final dx = (cx - painter.width / 2)
              .clamp(0.0, math.max(0.0, size.width - painter.width))
              .toDouble();
          if (dx < lastDrawnRight + spacingXs) continue;

          final double dy;
          if (point.value < 0) {
            dy = (valueY + valueOffset).clamp(
              minY,
              math.max(minY, maxYForNegative - painter.height),
            );
          } else {
            dy = (valueY - valueOffset - painter.height).clamp(
              minY,
              math.max(minY, size.height - painter.height),
            );
          }
          painter.paint(canvas, Offset(dx, dy));
          lastDrawnRight = dx + painter.width;
        }
      }

      if (showLabels && bottomPadding >= maxXLabelHeight) {
        final minGap = spacingXs;
        final requiredSpan = maxXLabelWidth + minGap;
        final xSpacing = points.length == 1
            ? plotRect.width
            : type == KitChartType.line
            ? plotRect.width / (points.length - 1)
            : slotWidth;
        final labelStep = points.length == 1 || xSpacing <= 0
            ? 1
            : math.max(1, (requiredSpan / xSpacing).ceil());
        final dy = math.max(0.0, size.height - maxXLabelHeight);
        var lastDrawnRight = double.negativeInfinity;

        for (var i = 0; i < points.length; i += labelStep) {
          final original = xPainters[i];
          final painter = original.width > size.width
              ? layoutText(points[i].label, labelStyle, maxWidth: size.width)
              : original;
          final dx = (xFor(i) - painter.width / 2)
              .clamp(0.0, math.max(0.0, size.width - painter.width))
              .toDouble();
          if (dx < lastDrawnRight + minGap) continue;
          painter.paint(canvas, Offset(dx, dy));
          lastDrawnRight = dx + painter.width;
        }
      }
    } finally {
      for (final painter in painters) {
        painter.dispose();
      }
    }
  }

  void _paintLine(
    Canvas canvas,
    Rect plotRect,
    double zeroY,
    double Function(int index) xFor,
    double Function(double value) yFor,
    double strokeWidth,
    double dotRadius,
  ) {
    final offsets = <Offset>[
      for (var i = 0; i < points.length; i++)
        Offset(xFor(i), yFor(points[i].value)),
    ];

    if (offsets.length >= 2) {
      final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);
      for (var i = 1; i < offsets.length; i++) {
        linePath.lineTo(offsets[i].dx, offsets[i].dy);
      }

      if (fillArea) {
        final fillPath = Path.from(linePath)
          ..lineTo(offsets.last.dx, zeroY)
          ..lineTo(offsets.first.dx, zeroY)
          ..close();
        final fillPaint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              primaryColor.withValues(alpha: 0.24),
              primaryColor.withValues(alpha: 0.0),
            ],
          ).createShader(plotRect)
          ..style = PaintingStyle.fill;
        canvas.save();
        canvas.clipRect(plotRect);
        canvas.drawPath(fillPath, fillPaint);
        canvas.restore();
      }

      final linePaint = Paint()
        ..color = primaryColor
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      canvas.drawPath(linePath, linePaint);
    }

    final pointSpacing = offsets.length <= 1
        ? plotRect.width
        : plotRect.width / (offsets.length - 1);
    if (offsets.length == 1 || pointSpacing >= spacingSm) {
      final borderPaint = Paint()
        ..color = surfaceColor
        ..style = PaintingStyle.fill;
      for (var i = 0; i < offsets.length; i++) {
        final center = offsets[i];
        final dotPaint = Paint()
          ..color = points[i].color ?? primaryColor
          ..style = PaintingStyle.fill;
        canvas.drawCircle(center, dotRadius + strokeWidth / 2, borderPaint);
        canvas.drawCircle(center, dotRadius, dotPaint);
      }
    }
  }

  void _paintBars(
    Canvas canvas,
    Rect plotRect,
    double zeroY,
    double slotWidth,
    double Function(int index) xFor,
    double Function(double value) yFor,
  ) {
    final maxBarWidth = spacingXl * 1.5;
    final barWidth = points.length == 1
        ? math.min(plotRect.width * 0.4, maxBarWidth)
        : math.max(1.0, math.min(slotWidth * 0.6, maxBarWidth));
    final halfWidth = barWidth / 2;
    final radius = Radius.circular(barRadius);
    final zeroThickness = math.min(spacingXs / 2, plotRect.height);

    for (var i = 0; i < points.length; i++) {
      final point = points[i];
      final cx = xFor(i);
      final valueY = yFor(point.value);
      final barPaint = Paint()
        ..color = point.color ?? primaryColor
        ..style = PaintingStyle.fill;

      if (point.value == 0) {
        final top = (zeroY - zeroThickness / 2)
            .clamp(
              plotRect.top,
              math.max(plotRect.top, plotRect.bottom - zeroThickness),
            )
            .toDouble();
        final rect = Rect.fromLTWH(
          cx - halfWidth,
          top,
          barWidth,
          zeroThickness,
        );
        canvas.drawRect(rect, barPaint);
      } else if (point.value > 0) {
        final rect = Rect.fromLTRB(
          cx - halfWidth,
          math.min(valueY, zeroY),
          cx + halfWidth,
          zeroY,
        );
        canvas.drawRRect(
          RRect.fromRectAndCorners(rect, topLeft: radius, topRight: radius),
          barPaint,
        );
      } else {
        final rect = Rect.fromLTRB(
          cx - halfWidth,
          zeroY,
          cx + halfWidth,
          math.max(valueY, zeroY),
        );
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            rect,
            bottomLeft: radius,
            bottomRight: radius,
          ),
          barPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _KitChartPainter oldDelegate) {
    return !_pointsEqual(oldDelegate.points, points) ||
        oldDelegate.type != type ||
        oldDelegate.showGrid != showGrid ||
        oldDelegate.showLabels != showLabels ||
        oldDelegate.showValues != showValues ||
        oldDelegate.fillArea != fillArea ||
        oldDelegate.gridLines != gridLines ||
        oldDelegate.formatValue != formatValue ||
        oldDelegate.formatAxisValue != formatAxisValue ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.surfaceColor != surfaceColor ||
        oldDelegate.gridColor != gridColor ||
        oldDelegate.axisColor != axisColor ||
        oldDelegate.labelStyle != labelStyle ||
        oldDelegate.valueStyle != valueStyle ||
        oldDelegate.spacingXs != spacingXs ||
        oldDelegate.spacingSm != spacingSm ||
        oldDelegate.spacingMd != spacingMd ||
        oldDelegate.spacingXl != spacingXl ||
        oldDelegate.barRadius != barRadius ||
        oldDelegate.textScaler != textScaler ||
        oldDelegate.textDirection != textDirection;
  }
}

bool _pointsEqual(List<KitChartPoint> a, List<KitChartPoint> b) {
  if (identical(a, b)) return true;
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

String _defaultFormatValue(double value) {
  if (!value.isFinite) return '';
  final cleaned = value == 0 ? 0.0 : value;
  if ((cleaned - cleaned.roundToDouble()).abs() < 1e-9 &&
      cleaned.abs() < 1e15) {
    return cleaned.round().toString();
  }
  final absValue = cleaned.abs();
  final decimals = absValue >= 100
      ? 1
      : absValue >= 1
      ? 2
      : 3;
  final fixed = cleaned.toStringAsFixed(decimals);
  final trimmed = fixed
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '');
  return trimmed == '-0' ? '0' : trimmed;
}
