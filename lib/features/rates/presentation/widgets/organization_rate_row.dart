import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/organization_currency_rate.dart';

class OrganizationRateRow extends StatelessWidget {
  const OrganizationRateRow(this.rate, {super.key});

  final OrganizationCurrencyRate rate;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 54,
            child: Text(rate.code, style: textTheme.titleMedium),
          ),
          Expanded(
            child: _RateValue(value: rate.buy, code: rate.code),
          ),
          Expanded(
            child: _RateValue(value: rate.sell, code: rate.code),
          ),
        ],
      ),
    );
  }
}

class _RateValue extends StatelessWidget {
  const _RateValue({required this.value, required this.code});

  final double? value;
  final String code;

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatRate(value),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyLarge,
    );
  }

  String _formatRate(double? value) {
    if (value == null) {
      return '-';
    }

    return value.toStringAsFixed(_fractionDigits());
  }

  int _fractionDigits() {
    return switch (code.toUpperCase()) {
      'RUB' => 3,
      'KZT' => 4,
      _ => 2,
    };
  }
}
