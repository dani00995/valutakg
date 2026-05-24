import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';

class RateChartLoadedView extends StatelessWidget {
  const RateChartLoadedView({
    required this.snapshot,
    required this.availableCurrencyCodes,
    required this.selectedCurrencyCode,
    required this.isLoading,
    required this.errorMessage,
    required this.onCurrencySelected,
    super.key,
  });

  final RateChartSnapshot snapshot;
  final List<String> availableCurrencyCodes;
  final String selectedCurrencyCode;
  final bool isLoading;
  final String? errorMessage;
  final ValueChanged<String> onCurrencySelected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final chartMessage =
        errorMessage ??
        (!snapshot.hasData ? context.l10n.chartDataUnavailable : null);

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
                Expanded(
                  child: Text(
                    context.l10n.trendFor(snapshot.currencyCode),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _updatedAtLabel(context),
                  maxLines: 1,
                  style: textTheme.labelMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            _CurrencySelector(
              currencyCodes: availableCurrencyCodes,
              selectedCurrencyCode: selectedCurrencyCode,
              onCurrencySelected: onCurrencySelected,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              children: [
                _LegendItem(
                  color: AppTheme.success,
                  label: '${context.l10n.buy} ${_lastValue(snapshot.buy)}',
                ),
                _LegendItem(
                  color: AppTheme.accent,
                  label: '${context.l10n.sell} ${_lastValue(snapshot.sell)}',
                ),
              ],
            ),
            if (chartMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                chartMessage,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              height: 168,
              width: double.infinity,
              child: Stack(
                children: [
                  if (snapshot.hasData)
                    Positioned.fill(
                      child: LineChart(
                        _chartData(
                          context: context,
                          buyColor: AppTheme.success,
                          sellColor: AppTheme.accent,
                        ),
                      ),
                    )
                  else
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withValues(alpha: 0.04),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            context.l10n.chartDataUnavailable,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                      ),
                    ),
                  if (isLoading)
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.surface.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _updatedAtLabel(BuildContext context) {
    final lastPoint = _lastPoint();
    if (lastPoint == null) {
      return '';
    }

    final time = lastPoint.time.toLocal();
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return context.l10n.updatedAt('$hour:$minute');
  }

  RateChartPoint? _lastPoint() {
    final points = [...snapshot.buy, ...snapshot.sell];
    if (points.isEmpty) {
      return null;
    }

    points.sort((first, second) => first.time.compareTo(second.time));
    return points.last;
  }

  String _lastValue(List<RateChartPoint> points) {
    if (points.isEmpty) {
      return '-';
    }
    return points.last.value.toStringAsFixed(2);
  }

  LineChartData _chartData({
    required BuildContext context,
    required Color buyColor,
    required Color sellColor,
  }) {
    final bounds = _RateChartBounds.fromPoints([
      ...snapshot.buy,
      ...snapshot.sell,
    ]);
    final gridColor = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.08);

    return LineChartData(
      minX: bounds.minX,
      maxX: bounds.maxX,
      minY: bounds.minY,
      maxY: bounds.maxY,
      clipData: const FlClipData.all(),
      gridData: FlGridData(
        drawVerticalLine: false,
        getDrawingHorizontalLine: (_) =>
            FlLine(color: gridColor, strokeWidth: 1),
      ),
      borderData: FlBorderData(show: false),
      titlesData: FlTitlesData(
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 28,
            interval: bounds.xInterval,
            getTitlesWidget: _bottomTitle,
          ),
        ),
      ),
      lineTouchData: LineTouchData(
        touchTooltipData: LineTouchTooltipData(
          getTooltipItems: (spots) {
            return spots
                .map((spot) {
                  return LineTooltipItem(
                    spot.y.toStringAsFixed(2),
                    TextStyle(
                      color: spot.barIndex == 0 ? buyColor : sellColor,
                      fontWeight: FontWeight.w800,
                    ),
                  );
                })
                .toList(growable: false);
          },
        ),
      ),
      lineBarsData: [
        _lineBarData(snapshot.buy, buyColor),
        _lineBarData(snapshot.sell, sellColor),
      ],
    );
  }

  LineChartBarData _lineBarData(List<RateChartPoint> points, Color color) {
    return LineChartBarData(
      spots: points.map(_toSpot).toList(growable: false),
      isCurved: true,
      color: color,
      barWidth: 2.5,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        color: color.withValues(alpha: 0.08),
      ),
    );
  }

  FlSpot _toSpot(RateChartPoint point) {
    return FlSpot(point.time.millisecondsSinceEpoch.toDouble(), point.value);
  }

  Widget _bottomTitle(double value, TitleMeta meta) {
    final time = DateTime.fromMillisecondsSinceEpoch(value.round()).toLocal();
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');

    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        '$hour:$minute',
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _RateChartBounds {
  const _RateChartBounds({
    required this.minX,
    required this.maxX,
    required this.minY,
    required this.maxY,
  });

  factory _RateChartBounds.fromPoints(List<RateChartPoint> points) {
    var minX = points.first.time.millisecondsSinceEpoch.toDouble();
    var maxX = minX;
    var minY = points.first.value;
    var maxY = minY;

    for (final point in points) {
      final x = point.time.millisecondsSinceEpoch.toDouble();
      if (x < minX) {
        minX = x;
      }
      if (x > maxX) {
        maxX = x;
      }
      if (point.value < minY) {
        minY = point.value;
      }
      if (point.value > maxY) {
        maxY = point.value;
      }
    }

    final yPadding = ((maxY - minY).abs() * 0.12).clamp(0.05, 1.0);

    return _RateChartBounds(
      minX: minX,
      maxX: maxX == minX ? minX + 1 : maxX,
      minY: minY - yPadding,
      maxY: maxY + yPadding,
    );
  }

  final double minX;
  final double maxX;
  final double minY;
  final double maxY;

  double get xInterval =>
      ((maxX - minX) / 2).clamp(1, double.infinity).toDouble();
}

class _CurrencySelector extends StatelessWidget {
  const _CurrencySelector({
    required this.currencyCodes,
    required this.selectedCurrencyCode,
    required this.onCurrencySelected,
  });

  final List<String> currencyCodes;
  final String selectedCurrencyCode;
  final ValueChanged<String> onCurrencySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: currencyCodes.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final code = currencyCodes[index];
          final isSelected = code == selectedCurrencyCode;

          return ChoiceChip(
            key: ValueKey('rate-chart-currency-$code'),
            label: Text(code.toUpperCase()),
            selected: isSelected,
            onSelected: (_) => onCurrencySelected(code),
            showCheckmark: false,
            labelStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: isSelected ? Colors.white : null,
            ),
            selectedColor: AppTheme.accent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          );
        },
      ),
    );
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
