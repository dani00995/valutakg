import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';

class RateChartSnapshot {
  const RateChartSnapshot({
    required this.currencyCode,
    required this.buy,
    required this.sell,
  });

  final String currencyCode;
  final List<RateChartPoint> buy;
  final List<RateChartPoint> sell;

  bool get hasData => buy.isNotEmpty || sell.isNotEmpty;
}
