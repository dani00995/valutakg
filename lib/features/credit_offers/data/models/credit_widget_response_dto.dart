import 'package:valutakg/features/credit_offers/domain/entities/credit_offer.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_rate.dart';
import 'package:valutakg/features/credit_offers/domain/failures/credit_offers_failure.dart';

class CreditWidgetResponseDto {
  const CreditWidgetResponseDto({
    required this.success,
    required this.type,
    required this.options,
    required this.data,
  });

  factory CreditWidgetResponseDto.fromJson(Map<String, dynamic> json) {
    return CreditWidgetResponseDto(
      success: json['success'] == true,
      type: json['type']?.toString() ?? '',
      options: _asMap(json['options']),
      data: _asList(json['data']),
    );
  }

  final bool success;
  final String type;
  final Map<String, dynamic> options;
  final List<dynamic> data;

  CreditOffersSnapshot toDomain() {
    if (!success) {
      throw const CreditOffersFailure(
        'Credit widget response was not successful',
      );
    }

    return CreditOffersSnapshot(
      type: type,
      enableCreditForm: options['enable_credit_form'] == true,
      enableCardForm: options['enable_card_form'] == true,
      offers: data
          .whereType<Map<String, dynamic>>()
          .map(_toOffer)
          .toList(growable: false),
    );
  }

  static CreditOffer _toOffer(Map<String, dynamic> json) {
    final organization = _asMap(json['organization']);
    final featuredPositions = _asMap(json['featured_positions']);

    return CreditOffer(
      id: _toInt(json['id']) ?? 0,
      title: json['title']?.toString() ?? 'Credit offer',
      bankTitle: organization['title']?.toString() ?? 'Bank',
      bankLogoUrl: organization['logo']?.toString(),
      minRateLabel: json['min_rate']?.toString(),
      maxPeriodLabel: json['max_period']?.toString(),
      currencyCodes: _stringList(json['currencies'], 'code'),
      typeTitles: _stringList(json['types'], 'title'),
      rates: _asList(
        json['rates'],
      ).whereType<Map<String, dynamic>>().map(_toRate).toList(growable: false),
      isIslamic: json['is_islamic'] == true,
      isFeatured: featuredPositions.values.any((value) => value == true),
    );
  }

  static CreditRate _toRate(Map<String, dynamic> json) {
    return CreditRate(
      currencyTitle: json['currency_title']?.toString(),
      rate: _toDouble(json['rate']),
      effectiveRate: _toDouble(json['effective_rate']),
      periodMonths: _toInt(json['period']),
      amountFrom: _toInt(json['amount_from']),
      amountTo: _toInt(json['amount_to']),
    );
  }

  static List<String> _stringList(Object? value, String key) {
    return _asList(value)
        .whereType<Map<String, dynamic>>()
        .map((item) => item[key]?.toString())
        .whereType<String>()
        .where((item) => item.isNotEmpty)
        .toList(growable: false);
  }

  static Map<String, dynamic> _asMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return const {};
  }

  static List<dynamic> _asList(Object? value) {
    if (value is List<dynamic>) {
      return value;
    }
    return const [];
  }

  static double? _toDouble(Object? value) {
    if (value == null) {
      return null;
    }
    return double.tryParse(value.toString());
  }

  static int? _toInt(Object? value) {
    if (value == null) {
      return null;
    }
    if (value is int) {
      return value;
    }
    return int.tryParse(value.toString());
  }
}
