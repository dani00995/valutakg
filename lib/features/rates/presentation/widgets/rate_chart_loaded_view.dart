import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_painter.dart';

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
                Expanded(
                  child: Text(
                    '${snapshot.currencyCode} trend',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _updatedAtLabel(),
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
                  label: 'Buy ${_lastValue(snapshot.buy)}',
                ),
                _LegendItem(
                  color: AppTheme.accent,
                  label: 'Sell ${_lastValue(snapshot.sell)}',
                ),
              ],
            ),
            if (errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                errorMessage!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              height: 142,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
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

  String _updatedAtLabel() {
    final lastPoint = _lastPoint();
    if (lastPoint == null) {
      return '';
    }

    final time = lastPoint.time.toLocal();
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return 'Updated $hour:$minute';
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
