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
        const SizedBox(height: 14),
        const _RatesColumnLabels(),
        const SizedBox(height: 4),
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

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 68),
        Expanded(
          child: _RatesHeaderTitle(
            title: 'Средний курс',
            subtitle: 'за последние два часа',
            style: textTheme.titleMedium,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _RatesHeaderTitle(
            title: 'Лучший курс',
            subtitle: 'по участникам',
            style: textTheme.titleMedium,
          ),
        ),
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
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: style,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.help_rounded,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
          ],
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

class _RatesColumnLabels extends StatelessWidget {
  const _RatesColumnLabels();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium;

    return Row(
      children: [
        const SizedBox(width: 68),
        Expanded(child: _ColumnLabel('покупка', style: style)),
        Expanded(child: _ColumnLabel('продажа', style: style)),
        const SizedBox(width: 12),
        Expanded(child: _ColumnLabel('покупка', style: style)),
        Expanded(child: _ColumnLabel('продажа', style: style)),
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
