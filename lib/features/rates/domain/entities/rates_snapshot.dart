import 'package:valutakg/features/rates/domain/entities/central_bank_rate.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';

class RatesSnapshot {
  const RatesSnapshot({
    required this.averageRates,
    required this.bestRates,
    required this.centralBankRates,
    required this.updatedAt,
  });

  final List<CurrencyRate> averageRates;
  final List<CurrencyRate> bestRates;
  final List<CentralBankRate> centralBankRates;
  final DateTime? updatedAt;
}
