import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_comparison_row.dart';

class RatesComparisonTable extends StatelessWidget {
  const RatesComparisonTable({
    required this.averageRates,
    required this.bestRates,
    super.key,
  });

  final List<CurrencyRate> averageRates;
  final List<CurrencyRate> bestRates;

  @override
  Widget build(BuildContext context) {
    final rows = _buildRows();

    return Column(
      children: [
        const _RatesComparisonHeader(),
        const SizedBox(height: 12),
        const _RatesColumnLabels(),
        const SizedBox(height: 6),
        ...rows.map(
          (row) => RatesComparisonRow(
            code: row.code,
            averageRate: row.averageRate,
            bestRate: row.bestRate,
          ),
        ),
      ],
    );
  }

  List<_RatesComparisonRowData> _buildRows() {
    final averageByCode = {
      for (final rate in averageRates) rate.code.toUpperCase(): rate,
    };
    final bestByCode = {
      for (final rate in bestRates) rate.code.toUpperCase(): rate,
    };
    final codes = <String>{
      ...averageByCode.keys,
      ...bestByCode.keys,
    }.toList(growable: false);

    return codes
        .map(
          (code) => _RatesComparisonRowData(
            code: code,
            averageRate: averageByCode[code],
            bestRate: bestByCode[code],
          ),
        )
        .toList(growable: false);
  }
}

class _RatesComparisonHeader extends StatelessWidget {
  const _RatesComparisonHeader();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: _RatesHeaderTitle(
              title: 'Средний',
              subtitle: 'последние 2 часа',
              style: textTheme.titleMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              height: 28,
              child: VerticalDivider(
                width: 1,
                thickness: 1,
                color: colorScheme.outlineVariant.withValues(alpha: 0.7),
              ),
            ),
          ),
          Expanded(
            child: _RatesHeaderTitle(
              title: 'Лучший',
              subtitle: 'по участникам',
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatesColumnLabels extends StatelessWidget {
  const _RatesColumnLabels();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium;

    return Row(
      children: [
        const SizedBox(width: 68),
        Expanded(child: _ColumnLabel('avg buy', style: style)),
        Expanded(child: _ColumnLabel('avg sell', style: style)),
        const SizedBox(width: 12),
        Expanded(child: _ColumnLabel('best buy', style: style)),
        Expanded(child: _ColumnLabel('best sell', style: style)),
      ],
    );
  }
}

class _RatesHeaderTitle extends StatelessWidget {
  const _RatesHeaderTitle({
    required this.title,
    required this.subtitle,
    required this.style,
  });

  final String title;
  final String subtitle;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: style,
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _ColumnLabel extends StatelessWidget {
  const _ColumnLabel(this.text, {required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: style,
    );
  }
}

class _RatesComparisonRowData {
  const _RatesComparisonRowData({
    required this.code,
    required this.averageRate,
    required this.bestRate,
  });

  final String code;
  final CurrencyRate? averageRate;
  final CurrencyRate? bestRate;
}
