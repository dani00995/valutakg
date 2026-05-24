import 'package:valutakg/features/rates/domain/entities/organization_currency_rate.dart';

class RateOrganization {
  const RateOrganization({
    required this.id,
    required this.title,
    required this.url,
    required this.logoUrl,
    required this.isHighlighted,
    required this.updatedAt,
    required this.rates,
  });

  final int id;
  final String title;
  final String url;
  final String? logoUrl;
  final bool isHighlighted;
  final DateTime? updatedAt;
  final List<OrganizationCurrencyRate> rates;
}
