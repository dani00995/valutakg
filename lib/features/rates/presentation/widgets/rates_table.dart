import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_table_row.dart';

class RatesTable extends StatelessWidget {
  const RatesTable({required this.title, required this.rates, super.key});

  final String title;
  final List<CurrencyRate> rates;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: textTheme.labelMedium),
        const SizedBox(height: 8),
        ...rates.map(RatesTableRow.new),
      ],
    );
  }
}
