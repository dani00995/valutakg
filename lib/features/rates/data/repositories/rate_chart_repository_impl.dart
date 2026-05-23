import 'package:valutakg/features/rates/data/datasources/rate_chart_remote_data_source.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_chart_repository.dart';

class RateChartRepositoryImpl implements RateChartRepository {
  const RateChartRepositoryImpl(this._remoteDataSource);

  final RateChartRemoteDataSource _remoteDataSource;

  @override
  Future<RateChartSnapshot> getRateChart(String currencyCode) async {
    final response = await _remoteDataSource.getRateChart(currencyCode);
    return response.toDomain();
  }
}
