import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';

abstract class RateChartRepository {
  Future<RateChartSnapshot> getRateChart(String currencyCode);
}
