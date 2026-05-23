import 'package:valutakg/features/rates/data/datasources/rates_remote_data_source.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';

class RatesRepositoryImpl implements RatesRepository {
  const RatesRepositoryImpl(this._remoteDataSource);

  final RatesRemoteDataSource _remoteDataSource;

  @override
  Future<RatesSnapshot> getRatesSnapshot() async {
    final response = await _remoteDataSource.getRates();
    return response.toDomain();
  }
}
