import 'package:valutakg/features/credit_offers/domain/entities/credit_rate.dart';

class CreditOffer {
  const CreditOffer({
    required this.id,
    required this.title,
    required this.bankTitle,
    required this.bankLogoUrl,
    required this.minRateLabel,
    required this.maxPeriodLabel,
    required this.currencyCodes,
    required this.typeTitles,
    required this.rates,
    required this.isIslamic,
    required this.isFeatured,
  });

  final int id;
  final String title;
  final String bankTitle;
  final String? bankLogoUrl;
  final String? minRateLabel;
  final String? maxPeriodLabel;
  final List<String> currencyCodes;
  final List<String> typeTitles;
  final List<CreditRate> rates;
  final bool isIslamic;
  final bool isFeatured;

  CreditRate? get primaryRate {
    return rates.isEmpty ? null : rates.first;
  }
}
