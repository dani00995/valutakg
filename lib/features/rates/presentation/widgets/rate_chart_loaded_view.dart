import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_painter.dart';

class RateChartLoadedView extends StatelessWidget {
  const RateChartLoadedView({required this.snapshot, super.key});

  final RateChartSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    if (!snapshot.hasData) {
      return const SizedBox.shrink();
    }

    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '${snapshot.currencyCode} trend',
                  style: textTheme.titleLarge,
                ),
                const Spacer(),
                Text(_rangeLabel(), style: textTheme.labelMedium),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _LegendItem(
                  color: AppTheme.success,
                  label: 'Buy ${_lastValue(snapshot.buy)}',
                ),
                const SizedBox(width: 14),
                _LegendItem(
                  color: AppTheme.accent,
                  label: 'Sell ${_lastValue(snapshot.sell)}',
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 142,
              width: double.infinity,
              child: CustomPaint(
                painter: RateChartPainter(
                  buyPoints: snapshot.buy,
                  sellPoints: snapshot.sell,
                  buyColor: AppTheme.success,
                  sellColor: AppTheme.accent,
                  gridColor: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.08),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _rangeLabel() {
    final points = [...snapshot.buy, ...snapshot.sell];
    if (points.isEmpty) {
      return '';
    }

    final first = points.first.time;
    final last = points.last.time;
    return '${_dayMonth(first)} - ${_dayMonth(last)}';
  }

  String _dayMonth(DateTime value) {
    return '${value.day.toString().padLeft(2, '0')}.${value.month.toString().padLeft(2, '0')}';
  }

  String _lastValue(List<RateChartPoint> points) {
    if (points.isEmpty) {
      return '-';
    }
    return points.last.value.toStringAsFixed(2);
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: const SizedBox.square(dimension: 8),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
