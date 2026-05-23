import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';

class RateChartResponseDto {
  const RateChartResponseDto({
    required this.currencyCode,
    required this.buy,
    required this.sell,
  });

  factory RateChartResponseDto.fromJson({
    required String currencyCode,
    required Map<String, dynamic> json,
  }) {
    final data = _asMap(json['data']);

    return RateChartResponseDto(
      currencyCode: currencyCode.toUpperCase(),
      buy: _parsePoints(data['buy']),
      sell: _parsePoints(data['sell']),
    );
  }

  final String currencyCode;
  final List<RateChartPoint> buy;
  final List<RateChartPoint> sell;

  RateChartSnapshot toDomain() {
    return RateChartSnapshot(currencyCode: currencyCode, buy: buy, sell: sell);
  }

  static List<RateChartPoint> _parsePoints(Object? value) {
    if (value is! List<dynamic>) {
      return const [];
    }

    return value
        .map(_parsePoint)
        .whereType<RateChartPoint>()
        .toList(growable: false);
  }

  static RateChartPoint? _parsePoint(Object? value) {
    if (value is! List<dynamic> || value.length < 2) {
      return null;
    }

    final timestamp = _toInt(value[0]);
    final rateValue = _toDouble(value[1]);
    if (timestamp == null || rateValue == null) {
      return null;
    }

    return RateChartPoint(
      time: DateTime.fromMillisecondsSinceEpoch(timestamp),
      value: rateValue,
    );
  }

  static Map<String, dynamic> _asMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return const {};
  }

  static int? _toInt(Object? value) {
    if (value is int) {
      return value;
    }
    return int.tryParse(value?.toString() ?? '');
  }

  static double? _toDouble(Object? value) {
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse(value?.toString() ?? '');
  }
}
