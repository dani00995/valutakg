import 'package:flutter/material.dart';

class PortfolioChart extends StatelessWidget {
  const PortfolioChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88,
      width: double.infinity,
      child: CustomPaint(
        painter: _PortfolioChartPainter(
          lineColor: Colors.white,
          fillColor: Theme.of(
            context,
          ).colorScheme.primaryContainer.withValues(alpha: 0.45),
        ),
      ),
    );
  }
}

class _PortfolioChartPainter extends CustomPainter {
  const _PortfolioChartPainter({
    required this.lineColor,
    required this.fillColor,
  });

  final Color lineColor;
  final Color fillColor;

  static const List<double> _points = [
    0.70,
    0.76,
    0.62,
    0.65,
    0.50,
    0.55,
    0.43,
    0.48,
    0.34,
    0.38,
    0.24,
    0.30,
    0.22,
    0.18,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final fillPath = Path();
    final step = size.width / (_points.length - 1);

    for (var index = 0; index < _points.length; index++) {
      final x = index * step;
      final y = size.height * _points[index];

      if (index == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = lineColor
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _PortfolioChartPainter oldDelegate) {
    return oldDelegate.lineColor != lineColor ||
        oldDelegate.fillColor != fillColor;
  }
}
