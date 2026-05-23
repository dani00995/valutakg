import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';

class RatesComparisonRow extends StatelessWidget {
  const RatesComparisonRow({
    required this.code,
    required this.averageRate,
    required this.bestRate,
    super.key,
  });

  final String code;
  final CurrencyRate? averageRate;
  final CurrencyRate? bestRate;

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).dividerColor.withValues(alpha: 0.4);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: dividerColor)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            SizedBox(width: 68, child: _CurrencyLabel(code: code)),
            Expanded(
              child: _RateValue(
                code: code,
                value: averageRate?.buy,
                isHighlighted: false,
              ),
            ),
            Expanded(
              child: _RateValue(
                code: code,
                value: averageRate?.sell,
                isHighlighted: false,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _RateValue(
                code: code,
                value: bestRate?.buy,
                isHighlighted: true,
              ),
            ),
            Expanded(
              child: _RateValue(
                code: code,
                value: bestRate?.sell,
                isHighlighted: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrencyLabel extends StatelessWidget {
  const _CurrencyLabel({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Text(_flagFor(code), style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            code,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleMedium?.copyWith(
              color: textTheme.bodyMedium?.color,
            ),
          ),
        ),
      ],
    );
  }

  String _flagFor(String code) {
    return switch (code.toUpperCase()) {
      'USD' => '🇺🇸',
      'EUR' => '🇪🇺',
      'RUB' => '🇷🇺',
      'KZT' => '🇰🇿',
      'CNY' => '🇨🇳',
      'GBP' => '🇬🇧',
      _ => '¤',
    };
  }
}

class _RateValue extends StatelessWidget {
  const _RateValue({
    required this.code,
    required this.value,
    required this.isHighlighted,
  });

  final String code;
  final double? value;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final color = isHighlighted
        ? colorScheme.primary
        : textTheme.bodyLarge?.color;

    return Text(
      _formatRate(value),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: textTheme.titleMedium?.copyWith(
        color: color,
        fontWeight: FontWeight.w800,
        decoration: isHighlighted ? TextDecoration.underline : null,
        decorationColor: colorScheme.primary,
        decorationThickness: 2,
      ),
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
