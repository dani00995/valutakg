import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';

class RateChartPainter extends CustomPainter {
  const RateChartPainter({
    required this.buyPoints,
    required this.sellPoints,
    required this.buyColor,
    required this.sellColor,
    required this.gridColor,
  });

  final List<RateChartPoint> buyPoints;
  final List<RateChartPoint> sellPoints;
  final Color buyColor;
  final Color sellColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final allPoints = [...buyPoints, ...sellPoints];
    if (allPoints.length < 2) {
      return;
    }

    final bounds = _ChartBounds.fromPoints(allPoints);
    _drawGrid(canvas, size);
    _drawSeries(canvas, size, buyPoints, bounds, buyColor);
    _drawSeries(canvas, size, sellPoints, bounds, sellColor);
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (var index = 1; index <= 3; index++) {
      final y = size.height * index / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _drawSeries(
    Canvas canvas,
    Size size,
    List<RateChartPoint> points,
    _ChartBounds bounds,
    Color color,
  ) {
    if (points.length < 2) {
      return;
    }

    final path = Path();
    for (var index = 0; index < points.length; index++) {
      final offset = _mapPoint(points[index], size, bounds);
      if (index == 0) {
        path.moveTo(offset.dx, offset.dy);
      } else {
        path.lineTo(offset.dx, offset.dy);
      }
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  Offset _mapPoint(RateChartPoint point, Size size, _ChartBounds bounds) {
    final timeRange = math.max(1, bounds.maxTime - bounds.minTime);
    final valueRange = math.max(0.01, bounds.maxValue - bounds.minValue);
    final x =
        ((point.time.millisecondsSinceEpoch - bounds.minTime) / timeRange) *
        size.width;
    final normalizedY = (point.value - bounds.minValue) / valueRange;
    final y = size.height - (normalizedY * size.height);

    return Offset(x, y);
  }

  @override
  bool shouldRepaint(covariant RateChartPainter oldDelegate) {
    return oldDelegate.buyPoints != buyPoints ||
        oldDelegate.sellPoints != sellPoints ||
        oldDelegate.buyColor != buyColor ||
        oldDelegate.sellColor != sellColor ||
        oldDelegate.gridColor != gridColor;
  }
}

class _ChartBounds {
  const _ChartBounds({
    required this.minTime,
    required this.maxTime,
    required this.minValue,
    required this.maxValue,
  });

  factory _ChartBounds.fromPoints(List<RateChartPoint> points) {
    var minTime = points.first.time.millisecondsSinceEpoch;
    var maxTime = minTime;
    var minValue = points.first.value;
    var maxValue = minValue;

    for (final point in points) {
      final time = point.time.millisecondsSinceEpoch;
      minTime = math.min(minTime, time);
      maxTime = math.max(maxTime, time);
      minValue = math.min(minValue, point.value);
      maxValue = math.max(maxValue, point.value);
    }

    return _ChartBounds(
      minTime: minTime,
      maxTime: maxTime,
      minValue: minValue,
      maxValue: maxValue,
    );
  }

  final int minTime;
  final int maxTime;
  final double minValue;
  final double maxValue;
}
