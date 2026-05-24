import 'package:valutakg/features/rates/domain/entities/organization_currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';

class RateOrganizationsResponseDto {
  const RateOrganizationsResponseDto({required this.organizations});

  factory RateOrganizationsResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return RateOrganizationsResponseDto(
      organizations: data is List
          ? data
                .whereType<Map<String, dynamic>>()
                .map(RateOrganizationDto.fromJson)
                .toList(growable: false)
          : const [],
    );
  }

  final List<RateOrganizationDto> organizations;

  List<RateOrganization> toDomain() {
    return organizations
        .map((organization) => organization.toDomain())
        .toList(growable: false);
  }
}

class RateOrganizationDto {
  const RateOrganizationDto({
    required this.id,
    required this.title,
    required this.url,
    required this.logoUrl,
    required this.isHighlighted,
    required this.createdAt,
    required this.rates,
  });

  factory RateOrganizationDto.fromJson(Map<String, dynamic> json) {
    return RateOrganizationDto(
      id: _toInt(json['id']),
      title: json['title']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      logoUrl: json['logo']?.toString(),
      isHighlighted: json['highlight'] == true,
      createdAt: json['created_at']?.toString(),
      rates: _asMap(json['rates']),
    );
  }

  final int id;
  final String title;
  final String url;
  final String? logoUrl;
  final bool isHighlighted;
  final String? createdAt;
  final Map<String, dynamic> rates;

  RateOrganization toDomain() {
    return RateOrganization(
      id: id,
      title: title,
      url: url,
      logoUrl: logoUrl,
      isHighlighted: isHighlighted,
      updatedAt: DateTime.tryParse(createdAt ?? ''),
      rates: _toRates(rates),
    );
  }

  static List<OrganizationCurrencyRate> _toRates(Map<String, dynamic> json) {
    const codes = ['usd', 'eur', 'rub', 'kzt', 'cny', 'gbp'];

    return codes
        .map(
          (code) => OrganizationCurrencyRate(
            code: code.toUpperCase(),
            buy: _toDouble(json['buy_$code']),
            sell: _toDouble(json['sell_$code']),
          ),
        )
        .where((rate) => rate.buy != null || rate.sell != null)
        .toList(growable: false);
  }

  static Map<String, dynamic> _asMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return const {};
  }

  static int _toInt(Object? value) {
    if (value is int) {
      return value;
    }
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double? _toDouble(Object? value) {
    if (value == null) {
      return null;
    }
    return double.tryParse(value.toString());
  }
}
