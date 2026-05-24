import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/domain/use_cases/calculate_currency_conversion.dart';

void main() {
  const calculate = CalculateCurrencyConversion();
  const rates = [
    CurrencyRate(code: 'USD', buy: 87.4, sell: 87.8),
    CurrencyRate(code: 'EUR', buy: 101, sell: 102),
  ];

  test('converts foreign currency to KGS using buy rate', () {
    final result = calculate(
      amount: 100,
      fromCode: 'USD',
      toCode: 'KGS',
      rates: rates,
    );

    expect(result, 8740);
  });

  test('converts KGS to foreign currency using sell rate', () {
    final result = calculate(
      amount: 8780,
      fromCode: 'KGS',
      toCode: 'USD',
      rates: rates,
    );

    expect(result, 100);
  });

  test('converts between foreign currencies through KGS', () {
    final result = calculate(
      amount: 100,
      fromCode: 'USD',
      toCode: 'EUR',
      rates: rates,
    );

    expect(result, closeTo(85.69, 0.01));
  });
}
