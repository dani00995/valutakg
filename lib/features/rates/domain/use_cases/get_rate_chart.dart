import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_chart_repository.dart';

class GetRateChart {
  const GetRateChart(this._repository);

  final RateChartRepository _repository;

  Future<RateChartSnapshot> call(String currencyCode) {
    return _repository.getRateChart(currencyCode);
  }
}
