import 'package:valutakg/features/rates/domain/entities/central_bank_rate.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';

class RatesWidgetResponseDto {
  const RatesWidgetResponseDto({
    required this.averageRatesToday,
    required this.bestRatesToday,
    required this.centralBankRates,
  });

  factory RatesWidgetResponseDto.fromJson(Map<String, dynamic> json) {
    return RatesWidgetResponseDto(
      averageRatesToday: _asMap(json['averageRatesToday']),
      bestRatesToday: _asMap(json['bestRatesToday']),
      centralBankRates: _asMap(json['centralBankRates']),
    );
  }

  final Map<String, dynamic> averageRatesToday;
  final Map<String, dynamic> bestRatesToday;
  final Map<String, dynamic> centralBankRates;

  RatesSnapshot toDomain() {
    return RatesSnapshot(
      averageRates: _toCurrencyRates(averageRatesToday),
      bestRates: _toCurrencyRates(bestRatesToday),
      centralBankRates: _toCentralBankRates(centralBankRates),
      updatedAt: DateTime.tryParse(
        centralBankRates['updated_at']?.toString() ?? '',
      ),
    );
  }

  static Map<String, dynamic> _asMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return const {};
  }

  static List<CurrencyRate> _toCurrencyRates(Map<String, dynamic> json) {
    const codes = ['usd', 'eur', 'rub', 'kzt', 'cny', 'gbp'];

    return codes
        .map((code) {
          return CurrencyRate(
            code: code.toUpperCase(),
            buy: _toDouble(json['buy_$code']),
            sell: _toDouble(json['sell_$code']),
          );
        })
        .toList(growable: false);
  }

  static List<CentralBankRate> _toCentralBankRates(Map<String, dynamic> json) {
    const visibleCodes = ['usd', 'eur', 'rub', 'kzt', 'cny', 'gbp'];

    return visibleCodes
        .map((code) {
          return CentralBankRate(
            code: code.toUpperCase(),
            value: _toDouble(json[code]),
          );
        })
        .toList(growable: false);
  }

  static double? _toDouble(Object? value) {
    if (value == null) {
      return null;
    }
    return double.tryParse(value.toString());
  }
}
