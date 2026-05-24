import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';

class CalculateCurrencyConversion {
  const CalculateCurrencyConversion();

  double? call({
    required double amount,
    required String fromCode,
    required String toCode,
    required List<CurrencyRate> rates,
  }) {
    final normalizedFrom = fromCode.toUpperCase();
    final normalizedTo = toCode.toUpperCase();

    if (amount < 0) {
      return null;
    }
    if (normalizedFrom == normalizedTo) {
      return amount;
    }

    final amountInKgs = _toKgs(amount, normalizedFrom, rates);
    if (amountInKgs == null) {
      return null;
    }

    return _fromKgs(amountInKgs, normalizedTo, rates);
  }

  double? _toKgs(double amount, String currencyCode, List<CurrencyRate> rates) {
    if (currencyCode == 'KGS') {
      return amount;
    }

    final rate = _findRate(currencyCode, rates);
    final buy = rate?.buy;
    if (buy == null || buy <= 0) {
      return null;
    }

    return amount * buy;
  }

  double? _fromKgs(
    double amount,
    String currencyCode,
    List<CurrencyRate> rates,
  ) {
    if (currencyCode == 'KGS') {
      return amount;
    }

    final rate = _findRate(currencyCode, rates);
    final sell = rate?.sell;
    if (sell == null || sell <= 0) {
      return null;
    }

    return amount / sell;
  }

  CurrencyRate? _findRate(String currencyCode, List<CurrencyRate> rates) {
    for (final rate in rates) {
      if (rate.code.toUpperCase() == currencyCode) {
        return rate;
      }
    }
    return null;
  }
}
