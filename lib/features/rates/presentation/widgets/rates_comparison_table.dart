import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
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
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const SizedBox(width: 68),
          Expanded(
            child: _RatesHeaderGroup(
              title: context.l10n.average,
              style: textTheme.titleMedium,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _RatesHeaderGroup(
              title: context.l10n.best,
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

class _RatesHeaderGroup extends StatelessWidget {
  const _RatesHeaderGroup({required this.title, required this.style});

  final String title;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.labelMedium;

    return Column(
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: style,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(child: _ColumnLabel(context.l10n.buy, style: labelStyle)),
            Expanded(child: _ColumnLabel(context.l10n.sell, style: labelStyle)),
          ],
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
