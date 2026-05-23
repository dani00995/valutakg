import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_value_text.dart';

class RatesTableRow extends StatelessWidget {
  const RatesTableRow(this.rate, {super.key});

  final CurrencyRate rate;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: Text(rate.code, style: textTheme.titleMedium),
          ),
          Expanded(
            child: RatesValueText(label: 'Buy', value: rate.buy),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RatesValueText(label: 'Sell', value: rate.sell),
          ),
        ],
      ),
    );
  }
}
